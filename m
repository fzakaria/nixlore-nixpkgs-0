From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvm: 0.26.0 -> 0.27.0.post1
Date: Thu, 22 Oct 2026 00:38:13 +0000
Message-ID: <567044.c6329799890@nixpkgs.nixlore.dev>
In-Reply-To: <567044@nixpkgs.nixlore.dev>
References: <567044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567044#issuecomment-6329799890
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567044`
Commit: [`29c35dd2c50ba9dba1b1d9f1f0e8634b73677556`](https://github.com/NixOS/nixpkgs/commit/29c35dd2c50ba9dba1b1d9f1f0e8634b73677556) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29c35dd2c50ba9dba1b1d9f1f0e8634b73677556..pull/567044/head))
Merge: [`ca8c9231d7630468ae3fd10326697583cd165b52`](https://github.com/NixOS/nixpkgs/commit/ca8c9231d7630468ae3fd10326697583cd165b52)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39696245521/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l21s77zha8qhvsaqa410rf2rsz8w1050-tvm-0.27.0.post1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yw58mvfjywj85hpcp3xby4q4bfcsf9mf-tvm-0.27.0.post1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5byham7bpky6ib6mzcpmg6hz21gpbgky-tvm-0.27.0.post1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tvm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tvm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tvm
