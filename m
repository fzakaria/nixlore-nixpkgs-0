From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pkgs/development/compilers/llvm:_add_replacemen?= =?utf-8?q?t_entrypoint_using_mak=E2=80=A6?=
Date: Mon, 01 Sep 2025 16:52:43 +0000
Message-ID: <436350.c3242921613@nixpkgs.nixlore.dev>
In-Reply-To: <436350@nixpkgs.nixlore.dev>
References: <436350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436350#issuecomment-3242921613
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can it not be minimized just by adjusting the overrides in the ROCm tree?

It cannot as there's something with splicing going on because of how overrides change. The version attribute was different between the host or target, not entirely sure but that's what `nix-diff` was hinting at. I tried overriding it but ended up getting it to work in 1 way or another but not both to prevent rebuilds.
