From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshift: 4.22.0-202605222050 -> 5.0.0-202610271435
Date: Wed, 11 Nov 2026 13:08:35 +0000
Message-ID: <585756.c6796674710@nixpkgs.nixlore.dev>
In-Reply-To: <585756@nixpkgs.nixlore.dev>
References: <585756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585756#issuecomment-6796674710
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585756`
Commit: [`b7c6a8030b72c38670f903c403ecafe8ec05b6b4`](https://github.com/NixOS/nixpkgs/commit/b7c6a8030b72c38670f903c403ecafe8ec05b6b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7c6a8030b72c38670f903c403ecafe8ec05b6b4..pull/585756/head))
Merge: [`8d35485838985d3362a00e4322d298e2d01d73ad`](https://github.com/NixOS/nixpkgs/commit/8d35485838985d3362a00e4322d298e2d01d73ad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43024244874/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cjk0wiljcgvxm0ihqldg8z3976cqx05y-openshift-5.0.0-202610271435
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sxqil2jyiw8gxy300gizwgd4s1liiv8v-openshift-5.0.0-202610271435
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2h79838i0r6ilcp5kv2nlg3rxqxszm1c-openshift-5.0.0-202610271435
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openshift

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openshift

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- openshift
