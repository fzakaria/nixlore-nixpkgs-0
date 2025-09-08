From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_haskellPackages.*:_don=E2=80=99t_depend_on_GHC?= =?utf-8?q?=E2=80=99s_LLVM_version?=
Date: Mon, 08 Sep 2025 03:23:40 +0000
Message-ID: <441101.c3264447950@nixpkgs.nixlore.dev>
In-Reply-To: <441101@nixpkgs.nixlore.dev>
References: <441101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441101#issuecomment-3264447950
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* <https://github.com/SeanRBurton/spaceprobe/issues/1>
* <https://hackage.haskell.org/package/GlomeVec-0.2/GlomeVec.cabal>

🫠

Suggestions welcome. I still think the `cabal2nix` change is correct – the other packages are `libclang` bindings that just so happen to be broken, and don’t set `-fllvm` – but presumably something needs to be done here. Patching out the `-fllvm` from both of these and removing the `GlomeVec` special case from `cabal2nix`?
