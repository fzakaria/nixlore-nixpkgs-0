From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splash-cli: init at 0.9.5
Date: Tue, 20 Oct 2026 00:40:29 +0000
Message-ID: <434192.c6280570521@nixpkgs.nixlore.dev>
In-Reply-To: <434192@nixpkgs.nixlore.dev>
References: <434192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434192#issuecomment-6280570521
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 434192`
Commit: [`44e417187e8ba9d40f6be4e49d088c49faf6eda2`](https://github.com/NixOS/nixpkgs/commit/44e417187e8ba9d40f6be4e49d088c49faf6eda2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44e417187e8ba9d40f6be4e49d088c49faf6eda2..pull/434192/head))
Merge: [`533de53a97a7146e0f1f553da2147e28d7bb3454`](https://github.com/NixOS/nixpkgs/commit/533de53a97a7146e0f1f553da2147e28d7bb3454)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39347639745/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hxmk68m5qsxq17hg8zdmy9r9ab2b5s12-splash-cli-0.9.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/99v3yqf8s8jdblz36gfyk2b5afk8ynpd-splash-cli-0.9.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/icc3fkw9krvinana33wq9dqnjxy1nvpg-splash-cli-0.9.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- splash-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- splash-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- splash-cli
