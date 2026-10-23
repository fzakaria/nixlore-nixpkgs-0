From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uftraceFull: 0.19 -> 0.20
Date: Fri, 23 Oct 2026 04:29:25 +0000
Message-ID: <557893.c6357401030@nixpkgs.nixlore.dev>
In-Reply-To: <557893@nixpkgs.nixlore.dev>
References: <557893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557893#issuecomment-6357401030
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557893`
Commit: [`0f0c281c4a639334ee8f37afa25365917107bc71`](https://github.com/NixOS/nixpkgs/commit/0f0c281c4a639334ee8f37afa25365917107bc71) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f0c281c4a639334ee8f37afa25365917107bc71..pull/557893/head))
Merge: [`4f4c253dca3427ea3dfd8018b282b0258d85f00d`](https://github.com/NixOS/nixpkgs/commit/4f4c253dca3427ea3dfd8018b282b0258d85f00d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39900167546/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iy914b562qq9dhpym7zddsyiyig7kv95-uftrace-0.20 \
  /nix/store/h6ba17ihjdwa4cvfrryhncwhav5l3yy6-uftrace-0.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dkp34px1122dwll36anx1377mg99hsgp-uftrace-0.20 \
  /nix/store/maxqgfkfkslhi6svs1xi65kjr5lhj8f2-uftrace-0.20
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- uftrace
- uftraceFull

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- uftraceFull
- uftrace

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
