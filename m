From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.i686-embedded.OVMF
Date: Mon, 29 Dec 2025 13:24:26 +0000
Message-ID: <474967.c3696511537@nixpkgs.nixlore.dev>
In-Reply-To: <474967@nixpkgs.nixlore.dev>
References: <474967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474967#issuecomment-3696511537
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream removed support for IA32 in 202511. You’ll need to stick with 202508 or earlier if you need this. https://github.com/tianocore/edk2/pull/11442
