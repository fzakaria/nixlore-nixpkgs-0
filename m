From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3sup: 0.13.13 -> 0.13.14
Date: Mon, 16 Nov 2026 22:11:32 +0000
Message-ID: <589049.c6930922756@nixpkgs.nixlore.dev>
In-Reply-To: <589049@nixpkgs.nixlore.dev>
References: <589049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589049#issuecomment-6930922756
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589049`
Commit: [`b7455bf948cfecdfe649f2ef57778912ae88dd3f`](https://github.com/NixOS/nixpkgs/commit/b7455bf948cfecdfe649f2ef57778912ae88dd3f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7455bf948cfecdfe649f2ef57778912ae88dd3f..pull/589049/head))
Merge: [`65fc1aa01d61c1a7109b0368e9866cbbe9aec8af`](https://github.com/NixOS/nixpkgs/commit/65fc1aa01d61c1a7109b0368e9866cbbe9aec8af)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43965900341/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rbfbbdkr0cfzim7yhrlxnciwn70qf5pa-nuv-3.0.1-beta.2405292059 \
  /nix/store/0h2555s3cl5pvh5hc8j769zlp62lsar1-k3sup-0.13.14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yl1q8v5w10rhnyl63c2h1yp6phzb77hw-k3sup-0.13.14 \
  /nix/store/a147g3bvzmxbx8ij8k5wqhnw7qz785i6-nuv-3.0.1-beta.2405292059
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mlq3jg0yjcql1882dl4i1g2ckml0sywh-k3sup-0.13.14 \
  /nix/store/y9jkwd54kkcyh8zyaa7pv6s7wk58kknq-nuv-3.0.1-beta.2405292059
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- k3sup
- nuv

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- nuv
- k3sup

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- k3sup
- nuv
