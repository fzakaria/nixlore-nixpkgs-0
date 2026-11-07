From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitops: 1.16.0 -> 1.17.0
Date: Sat, 07 Nov 2026 07:49:27 +0000
Message-ID: <584205.c6704111010@nixpkgs.nixlore.dev>
In-Reply-To: <584205@nixpkgs.nixlore.dev>
References: <584205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584205#issuecomment-6704111010
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584205`
Commit: [`0361efdf140d9bda18319027d50c56abe7585455`](https://github.com/NixOS/nixpkgs/commit/0361efdf140d9bda18319027d50c56abe7585455) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0361efdf140d9bda18319027d50c56abe7585455..pull/584205/head))
Merge: [`512d38481fc1cf0f0139f4c37ed7c2207dce5c5b`](https://github.com/NixOS/nixpkgs/commit/512d38481fc1cf0f0139f4c37ed7c2207dce5c5b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42352561419/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ih4fi7vg1z551zva39lp4p388iy4v7al-kitops-1.17.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fg5ajy38ydmz51ya8xl9qi3ary5sy0d7-kitops-1.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kitops

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kitops

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kitops
