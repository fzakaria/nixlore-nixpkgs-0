From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: fix dependencies
Date: Tue, 19 Aug 2025 13:09:00 +0000
Message-ID: <434984.c3200698024@nixpkgs.nixlore.dev>
In-Reply-To: <434984@nixpkgs.nixlore.dev>
References: <434984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434984#issuecomment-3200698024
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434984`
Commit: [`657a0becc4ebb3d4648dff8e916def7b240301a2`](https://github.com/NixOS/nixpkgs/commit/657a0becc4ebb3d4648dff8e916def7b240301a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/657a0becc4ebb3d4648dff8e916def7b240301a2..pull/434984/head))
Merge: [`79891445e528514d48e6f52be719d43542e1370b`](https://github.com/NixOS/nixpkgs/commit/79891445e528514d48e6f52be719d43542e1370b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17070326570

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434984-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ig6bhpp39d797dkz81qrvfix9ramn0q-gogh-361
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434984-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mwp36r22b7b4fxxnkkp826pc9rgirsvm-gogh-361
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434984-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/46dax3fjhjwlhq5gyhar6bsbhxw51rpc-gogh-361
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434984-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1h28n35nlkaqb8rpc8k7b7y0ca2xnz5h-gogh-361
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gogh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gogh

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gogh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gogh
