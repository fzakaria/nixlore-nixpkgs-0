From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k8sgpt: 0.4.39 -> 0.4.41
Date: Tue, 20 Oct 2026 19:08:26 +0000
Message-ID: <572249.c6298989214@nixpkgs.nixlore.dev>
In-Reply-To: <572249@nixpkgs.nixlore.dev>
References: <572249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572249#issuecomment-6298989214
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572249`
Commit: [`9db9ce4759fe59ed1bcf6ad82a2096ef2b1c056f`](https://github.com/NixOS/nixpkgs/commit/9db9ce4759fe59ed1bcf6ad82a2096ef2b1c056f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9db9ce4759fe59ed1bcf6ad82a2096ef2b1c056f..pull/572249/head))
Merge: [`a046f0676a589c6a1b3bea74669afa492a23725e`](https://github.com/NixOS/nixpkgs/commit/a046f0676a589c6a1b3bea74669afa492a23725e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39477243641/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mvpv0rqd8l1z1zdh7drdiznkvkd7xn7i-k8sgpt-0.4.40
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/64jigkdsk8g3dcb1gx32pmgrzxrk7qyz-k8sgpt-0.4.40
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- k8sgpt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- k8sgpt

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- k8sgpt
