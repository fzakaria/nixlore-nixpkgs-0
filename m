From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canon-cups-ufr2: error when processing prints
Date: Sat, 18 Oct 2025 10:56:19 +0000
Message-ID: <440634.c3418220684@nixpkgs.nixlore.dev>
In-Reply-To: <440634@nixpkgs.nixlore.dev>
References: <440634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440634#issuecomment-3418220684
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I jumped into one generation plasma-25.05.20250402.2c8d3f4 which is supposed to be before the last commit, but it didn't work either. It didn't show the same error message as OP though. It just didn't show anything and my print queue didn't receive anything.

Yeah, that's expected. https://github.com/NixOS/nixpkgs/commit/80314e12ffd9554cbd6261ca9bfad7a290452b6f (the last commit) was a bugfix to a change to the packaging of libstdc++. 

Your working nixpkgs commit 303bd8071377433a2d8f76e684ec773d70c5b642 does include the big rework (https://github.com/NixOS/nixpkgs/commit/6a289bafb98fa8e38cbd3614c9f460cb8ab17eba) though, so I really have no idea why it broke. Nothing in the driver or its packaging changed since, so it has to be some dependency that changed in nixpkgs.
