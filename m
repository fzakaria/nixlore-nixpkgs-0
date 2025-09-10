From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pkgs/development/compilers/llvm:_add_replacemen?= =?utf-8?q?t_entrypoint_using_mak=E2=80=A6?=
Date: Wed, 10 Sep 2025 22:55:14 +0000
Message-ID: <436350.c3276778077@nixpkgs.nixlore.dev>
In-Reply-To: <436350@nixpkgs.nixlore.dev>
References: <436350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436350#issuecomment-3276778077
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't do that `inherit`. It does not share the override call and will macro-expsnd to doing it for every single attribute. You need a `let`. Yes this is horrible.

@emilazy I thought this had been fixed since [Lix 2.90](<https://git.lix.systems/lix-project/lix/commit/b667b4cded1b9d974157f27761d8648b372d27bf>) and [CppNix 2.21](<https://github.com/NixOS/nix/commit/4c7f0ef6cac4fddbbbcc3ef9304aa77786f9ef17>). Is this concern just for those still running CppNix \<2.21?
