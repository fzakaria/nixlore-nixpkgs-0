From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.camlp5:_8.05.00_=E2=86=92_8.05.01?=
Date: Wed, 27 May 2026 14:56:01 +0000
Message-ID: <522480.c4555717570@nixpkgs.nixlore.dev>
In-Reply-To: <522480@nixpkgs.nixlore.dev>
References: <522480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522480#issuecomment-4555717570
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl should we drop prooftree or keep it until gtksourceview is dropped? https://github.com/NixOS/nixpkgs/issues/410814

also prooftree is pinned to ocaml 4.12 which is broken on darwin

i think i could get it to build but that would required touching gtksourceview (which idk how long it will last) and repin 4.12 to 4.14
