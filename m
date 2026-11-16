From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonoscli: 0.3.5 -> 0.3.6
Date: Mon, 16 Nov 2026 22:03:48 +0000
Message-ID: <589100.c6930747024@nixpkgs.nixlore.dev>
In-Reply-To: <589100@nixpkgs.nixlore.dev>
References: <589100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589100#issuecomment-6930747024
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589100`
Commit: [`261a0de63c75173978036d9ea2d4158f528752fd`](https://github.com/NixOS/nixpkgs/commit/261a0de63c75173978036d9ea2d4158f528752fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/261a0de63c75173978036d9ea2d4158f528752fd..pull/589100/head))
Merge: [`5e009d95219ecb9c9c91180e318386428bac9d80`](https://github.com/NixOS/nixpkgs/commit/5e009d95219ecb9c9c91180e318386428bac9d80)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43963376157/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4xcaaawdxwc6nm02mz546hqfiam0n8jm-sonoscli-0.3.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jrlsyk0nqaign8yp5v2qq4fv8xh9qhaz-sonoscli-0.3.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/22kzsp756jk4bini42j4bzvdljllhsfg-sonoscli-0.3.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sonoscli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sonoscli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sonoscli
