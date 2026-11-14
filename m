From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twm: 0.13.0 -> 0.13.1
Date: Sat, 14 Nov 2026 08:30:33 +0000
Message-ID: <587841.c6874563132@nixpkgs.nixlore.dev>
In-Reply-To: <587841@nixpkgs.nixlore.dev>
References: <587841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587841#issuecomment-6874563132
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587841`
Commit: [`5e068b984bac493eaa094be0c9d0debe06cff864`](https://github.com/NixOS/nixpkgs/commit/5e068b984bac493eaa094be0c9d0debe06cff864) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e068b984bac493eaa094be0c9d0debe06cff864..pull/587841/head))
Merge: [`b7eec79376598328fc75232be012e0e650a57bf6`](https://github.com/NixOS/nixpkgs/commit/b7eec79376598328fc75232be012e0e650a57bf6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43575509929/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a4am5838pz8dl54wf20069ah5jf2qc21-twm-0.13.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4cblfbhjvnxyj6xvzjajbr64sz5r2wsk-twm-0.13.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cjvprnc4rnkxwv0amwfb6q2cg6aff8f6-twm-0.13.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- twm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- twm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- twm
