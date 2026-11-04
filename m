From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebeat8: 8.19.19 -> 8.19.24
Date: Wed, 04 Nov 2026 08:55:34 +0000
Message-ID: <554497.c6626772895@nixpkgs.nixlore.dev>
In-Reply-To: <554497@nixpkgs.nixlore.dev>
References: <554497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554497#issuecomment-6626772895
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 554497`
Commit: [`f819cd68a666a25b575a88c608d2561371ac0f2a`](https://github.com/NixOS/nixpkgs/commit/f819cd68a666a25b575a88c608d2561371ac0f2a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f819cd68a666a25b575a88c608d2561371ac0f2a..pull/554497/head))
Merge: [`8de249cde490a1e1f465f2dad40252a66234e0a1`](https://github.com/NixOS/nixpkgs/commit/8de249cde490a1e1f465f2dad40252a66234e0a1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41800494682/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pimbn7n9akq4v3qmm4r9h6sn9210pdx4-filebeat-8.19.24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h6mckc9idvxvv5c188wwwlgqd1p8j71r-filebeat-8.19.24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s8an4fq419xfzjq6siqhkzpjlsd1alqm-filebeat-8.19.24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- filebeat8

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- filebeat8

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- filebeat8
