From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkg/tree-sitter-grammars.tree-sitter-quint: Build Failure due to hash mismatch in fetcher
Date: Thu, 19 Feb 2026 17:08:36 +0000
Message-ID: <492179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492179
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/81102a500602ed7c0a6bd744070058241208076b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix#L2119

```sh
nix build github:nixos/nixpkgs/nixos-unstable#tree-sitter-grammars.tree-sitter-quint                                              🖥️ 2 ─╯

error: hash mismatch in fixed-output derivation '/nix/store/hidqvh9256qlr2sg4l6pwpqi1hvq17gz-source.drv':
           likely URL: (unknown)
            specified: sha256-Eo9jvIhiRlMvNYSqQVS9/sIIkmIWpDJfenqObTWgy40=
                  got: sha256-WVSRFaj+X/S4DgyA6nWmRO+99iWG9Tr5hVrj53VB8E4=
        expected path: /nix/store/npfwk18gzyrhlzxjsz9nsnj2pn17xx1l-source
             got path: /nix/store/4nhrkbr2iqcxr2d5v9bvmmf6fx32pbii-source
error: 1 dependencies of derivation '/nix/store/idbfy6mjwnysdqwivdq0j410y2phjbm2-tree-sitter-quint-0-unstable-2025-04-09.drv' failed to build
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492179
