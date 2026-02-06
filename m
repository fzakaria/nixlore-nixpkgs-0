From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone: UI scaling issue
Date: Fri, 06 Feb 2026 15:14:32 +0000
Message-ID: <487639.c3860996971@nixpkgs.nixlore.dev>
In-Reply-To: <487639@nixpkgs.nixlore.dev>
References: <487639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487639#issuecomment-3860996971
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That does not seem to fix it.
Interestingly enough it is inconsistent.
I just now also tried the the linphone 5.x from the nixpkgs and it was scaled correctly.
Starting the PR version via `nix run github:NixOS/nixpkgs/pull/487626/head#linphone` or nix-review were both scaled wrong.
