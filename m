From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-machete: 0.9.2 -> 0.10.0
Date: Sat, 14 Nov 2026 23:02:33 +0000
Message-ID: <588359.c6885590381@nixpkgs.nixlore.dev>
In-Reply-To: <588359@nixpkgs.nixlore.dev>
References: <588359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588359#issuecomment-6885590381
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588359`
Commit: [`1f09c20547252d369fd8bc24a51de09d78fdc909`](https://github.com/NixOS/nixpkgs/commit/1f09c20547252d369fd8bc24a51de09d78fdc909) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f09c20547252d369fd8bc24a51de09d78fdc909..pull/588359/head))
Merge: [`f04c7f93983b94ddf28df2733b47a134a52bb311`](https://github.com/NixOS/nixpkgs/commit/f04c7f93983b94ddf28df2733b47a134a52bb311)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43647786929/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8ax83yk8bcng7r462wg4xjjdihgq8zsv-cargo-machete-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iii8b21563nvj1z26jjr0asrviw03ayy-cargo-machete-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5bn4hj34qiga90frsky63jwgh72han6p-cargo-machete-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-machete

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-machete

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-machete
