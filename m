From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.patricia-tree: 0.14.0 -> 0.15.0
Date: Fri, 23 Oct 2026 01:52:12 +0000
Message-ID: <559845.c6355478927@nixpkgs.nixlore.dev>
In-Reply-To: <559845@nixpkgs.nixlore.dev>
References: <559845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559845#issuecomment-6355478927
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559845`
Commit: [`64c3aa81257b4376f36a95a10534c0b03e7f50c7`](https://github.com/NixOS/nixpkgs/commit/64c3aa81257b4376f36a95a10534c0b03e7f50c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/64c3aa81257b4376f36a95a10534c0b03e7f50c7..pull/559845/head))
Merge: [`446e679a36bc1b120a44f45c9665b3b90b3f3930`](https://github.com/NixOS/nixpkgs/commit/446e679a36bc1b120a44f45c9665b3b90b3f3930)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39885908325/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bjafxcfmssavz10s4mim5sagdn8rgvas-ocaml5.5.1-patricia-tree-0.15.0 \
  /nix/store/s63gsnxfp099rp5h6p08d346i26h0412-ocaml4.14.4-colibri2-0.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gnwz6ai6i3cchx526yxshdai6mdjl3sv-ocaml4.14.4-colibri2-0.6 \
  /nix/store/j1bg36irlzgifyzw40ywb9g4ajf738zb-ocaml5.5.1-patricia-tree-0.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/794p72bypjmzaid1sisy511jibd8h598-ocaml5.5.1-patricia-tree-0.15.0 \
  /nix/store/2wx5bjmnwqzc102p8793g5g3qjvnfl7j-ocaml4.14.4-colibri2-0.6
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- colibri2
- ocamlPackages.patricia-tree (ocamlPackages_latest.patricia-tree)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.patricia-tree (ocamlPackages_latest.patricia-tree)
- colibri2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- colibri2
- ocamlPackages.patricia-tree (ocamlPackages_latest.patricia-tree)
