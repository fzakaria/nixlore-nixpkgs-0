From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: diffoscope: fails with KeyError when radare2 is in PATH
Date: Tue, 18 Aug 2026 06:05:27 +0000
Message-ID: <553088.c5324282382@nixpkgs.nixlore.dev>
In-Reply-To: <553088@nixpkgs.nixlore.dev>
References: <553088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553088#issuecomment-5324282382
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be an upstream bug in diffoscope caused by this https://github.com/radareorg/radare2/issues/21201

the decompiler automatically enables if r2 is found in path, and it [uses the offset key as a property]( https://salsa.debian.org/reproducible-builds/diffoscope/-/blob/master/diffoscope/comparators/decompile.py?ref_type=heads#L244). i've signed up on salsa.debian.org to open an issue but the account needs to be manually approved and i'm not sure how long that'll take (it says a few days).

maybe one of the maintainers already has an account?
