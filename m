From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-actions-runner: 3.1.0 -> 6.0.0
Date: Sat, 14 Nov 2026 08:45:48 +0000
Message-ID: <587783.c6874736822@nixpkgs.nixlore.dev>
In-Reply-To: <587783@nixpkgs.nixlore.dev>
References: <587783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587783#issuecomment-6874736822
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587783`
Commit: [`9060518115ea7ddc65f14bbbceca2e53ceed01ef`](https://github.com/NixOS/nixpkgs/commit/9060518115ea7ddc65f14bbbceca2e53ceed01ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9060518115ea7ddc65f14bbbceca2e53ceed01ef..pull/587783/head))
Merge: [`006374b43c278d055c4d2c6a86ad0aa981416c92`](https://github.com/NixOS/nixpkgs/commit/006374b43c278d055c4d2c6a86ad0aa981416c92)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43576921161/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xc5h9mqiw8fnp0cjr25kgjhcp8z7ljg2-gitea-actions-runner-6.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xa4g0zjwmjh31dla1zj18b9j97xscz7g-gitea-actions-runner-6.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wzq473nr3hcynxk3qq592i1b2m7yf9xi-gitea-actions-runner-6.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitea-actions-runner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitea-actions-runner

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitea-actions-runner
