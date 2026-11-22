From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathic: 1.6 -> 1.7
Date: Sun, 22 Nov 2026 10:01:33 +0000
Message-ID: <591485.c7077522390@nixpkgs.nixlore.dev>
In-Reply-To: <591485@nixpkgs.nixlore.dev>
References: <591485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591485#issuecomment-7077522390
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591485`
Commit: [`719d9a61fea5c652db0874683758ba5794497cd2`](https://github.com/NixOS/nixpkgs/commit/719d9a61fea5c652db0874683758ba5794497cd2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/719d9a61fea5c652db0874683758ba5794497cd2..pull/591485/head))
Merge: [`2c8acee61e4a84c7857883b44d5cff5a2c657cea`](https://github.com/NixOS/nixpkgs/commit/2c8acee61e4a84c7857883b44d5cff5a2c657cea)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45008342672/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aj5p3ilxdcfpl9nrck4n8wgh4f0y05z4-mathic-1.7 \
  /nix/store/47frrakbs6gvnsf9n5q7mdix0wq74ham-vimplugin-macaulay2-1.26.06 \
  /nix/store/4srzzyjg7libbc20qfzcxq0ml3s9ss01-macaulay2-1.26.06 \
  /nix/store/d5palisbvfcr0ls05zykj6zi7sfssmsf-mathicgb-1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y3l4kism1h20q679fa4zfnqvxwla46cm-mathic-1.7 \
  /nix/store/36yxfqrhzhnyqc0nxlbk4baxx0dr0i7c-mathicgb-1.4 \
  /nix/store/lhfbjg88z1xzk84ivamp2s0aavj5fi5d-macaulay2-1.26.06 \
  /nix/store/yfnrsamxc4n618afi2mx473093n1hj1p-vimplugin-macaulay2-1.26.06
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/27i1b94zg2vij1pc73553c3vpllgrw0d-mathicgb-1.4 \
  /nix/store/spz8acabjnrmdwv9rspjp8a9kif5nm34-mathic-1.7 \
  /nix/store/22bvafkbqx9kxsiqhk16gdr3spjdsy5r-macaulay2-1.26.06 \
  /nix/store/zjvx5pvy27dd30yj91alhk5fbqxj7saq-vimplugin-macaulay2-1.26.06
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- mathic
- mathicgb
- macaulay2
- vimPlugins.macaulay2

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- mathic
- mathicgb
- macaulay2
- vimPlugins.macaulay2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- macaulay2
- mathic
- mathicgb
- vimPlugins.macaulay2
