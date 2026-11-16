From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudquery: 6.43.0 -> 6.51.0
Date: Mon, 16 Nov 2026 23:07:37 +0000
Message-ID: <588971.c6932108309@nixpkgs.nixlore.dev>
In-Reply-To: <588971@nixpkgs.nixlore.dev>
References: <588971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588971#issuecomment-6932108309
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588971`
Commit: [`cab921e13de1f0c047062d9f24014ec0b512f5c2`](https://github.com/NixOS/nixpkgs/commit/cab921e13de1f0c047062d9f24014ec0b512f5c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cab921e13de1f0c047062d9f24014ec0b512f5c2..pull/588971/head))
Merge: [`901e469539e53064b48fdb0a0a250633fddde4aa`](https://github.com/NixOS/nixpkgs/commit/901e469539e53064b48fdb0a0a250633fddde4aa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43971503396/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/26wbn3i134bfa5bjqfxfla9klib7nplv-cloudquery-6.51.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rpqc08qwdpbzjj05zqnz1vpdr1bfcri5-cloudquery-6.51.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jj8wy5qxz39l52s6sidfimz4v8gv6ind-cloudquery-6.51.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cloudquery

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cloudquery

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cloudquery
