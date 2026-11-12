From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] static-web-server: 2.44.1 -> 2.44.2
Date: Thu, 12 Nov 2026 15:09:10 +0000
Message-ID: <587213.c6827381018@nixpkgs.nixlore.dev>
In-Reply-To: <587213@nixpkgs.nixlore.dev>
References: <587213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587213#issuecomment-6827381018
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587213`
Commit: [`63ae071c92812d9cb7b6cbc16d98a4faa88d7742`](https://github.com/NixOS/nixpkgs/commit/63ae071c92812d9cb7b6cbc16d98a4faa88d7742) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63ae071c92812d9cb7b6cbc16d98a4faa88d7742..pull/587213/head))
Merge: [`87e40d43705e055c88861d94386fffef7637511d`](https://github.com/NixOS/nixpkgs/commit/87e40d43705e055c88861d94386fffef7637511d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43241439928/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3hzmpfs4gcc4iy45aqdwn8ny7pz19ij2-static-web-server-2.44.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/00p9fmi5n2rygas9rjh0ylq7w8z1ffjb-static-web-server-2.44.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yyzpkkdfqnw0k5qi2j18f3a0bvzb9szs-static-web-server-2.44.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- static-web-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- static-web-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- static-web-server
