From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyairtable: 3.4.2 -> 3.5.1
Date: Wed, 21 Oct 2026 18:48:25 +0000
Message-ID: <568369.c6323873913@nixpkgs.nixlore.dev>
In-Reply-To: <568369@nixpkgs.nixlore.dev>
References: <568369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568369#issuecomment-6323873913
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568369`
Commit: [`17d03a42cc52b407552c0a28e13881389cc26b27`](https://github.com/NixOS/nixpkgs/commit/17d03a42cc52b407552c0a28e13881389cc26b27) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/17d03a42cc52b407552c0a28e13881389cc26b27..pull/568369/head))
Merge: [`3a62aab88527adb92053ef2f147e2d477f56b48c`](https://github.com/NixOS/nixpkgs/commit/3a62aab88527adb92053ef2f147e2d477f56b48c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39654768385/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4scf6ml2farxpr7c6pb0apcw29s642ac-python3.13-pyairtable-3.5.0.post1-dist \
  /nix/store/qqpqkx1d42sga89vxsn7w6syfimz200k-python3.14-pyairtable-3.5.0.post1 \
  /nix/store/fkbnzamchk96p758wzm4nz4qh0bn76sb-python3.13-pyairtable-3.5.0.post1 \
  /nix/store/xyg373lrw5f8lqvd52wm45441k6sgz00-python3.14-pyairtable-3.5.0.post1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d9hipb051v44ffvfcbvp2q76r7kksg5m-python3.13-pyairtable-3.5.0.post1-dist \
  /nix/store/0nniczxwiw4n83ispfavijlc7zlaz3px-python3.14-pyairtable-3.5.0.post1-dist \
  /nix/store/nyhlrl0nrzq1dpigadq4y8vx6xm0bq8r-python3.14-pyairtable-3.5.0.post1 \
  /nix/store/d0c8qr9y17ybfq844gmpfyib1zz8lf53-python3.13-pyairtable-3.5.0.post1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mqkx3hr2wbri8ggdjl900icpxyc854l1-python3.14-pyairtable-3.5.0.post1-dist \
  /nix/store/5m1dwid1yxnm9nmbr3bpabccqs6pf07z-python3.13-pyairtable-3.5.0.post1 \
  /nix/store/4k2n4cyx9a7iz1v9lpbhsgi0v30fpl94-python3.14-pyairtable-3.5.0.post1 \
  /nix/store/vlbrzf2lww70i7519yx3j4hv6f5amjv2-python3.13-pyairtable-3.5.0.post1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pyairtable
- python314Packages.pyairtable

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pyairtable
- python314Packages.pyairtable

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pyairtable
- python314Packages.pyairtable
