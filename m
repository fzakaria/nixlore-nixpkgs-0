From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: init at 2.0.1-unstable-2025-09-26
Date: Sun, 17 Aug 2025 21:23:45 +0000
Message-ID: <432318.c3194660567@nixpkgs.nixlore.dev>
In-Reply-To: <432318@nixpkgs.nixlore.dev>
References: <432318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432318#issuecomment-3194660567
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432318`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17025965633

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-432318-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lq2rb0m326r6yfny9b35k2k58kd1llfh-mtkclient-0-unstable-2025-06-08 \
  /nix/store/f2ynzrc957hcjxybqabfi41h6xcpfcal-mtkclient-0-unstable-2025-06-08-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-432318-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ylf6l7nf6l6xmr8mzpny0wahqdczj78q-mtkclient-0-unstable-2025-06-08 \
  /nix/store/z4wl4s99kjlfzarnc37x6wr2nzmdpb78-mtkclient-0-unstable-2025-06-08-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-432318-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0fd49s2wwgn4yg8fbsfldg7h922i0dhx-mtkclient-0-unstable-2025-06-08 \
  /nix/store/is0izrckknyl9q00jfwzfppqd4lsa93m-mtkclient-0-unstable-2025-06-08-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-432318-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8sgg5vbf5zjj51bpqgx3shqnhrbhhr4-mtkclient-0-unstable-2025-06-08 \
  /nix/store/wyakcm5ksyvg2l5lr9kzss3mjvl4zmr2-mtkclient-0-unstable-2025-06-08-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mtkclient
- mtkclient.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mtkclient
- mtkclient.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- mtkclient
- mtkclient.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- mtkclient
- mtkclient.dist
