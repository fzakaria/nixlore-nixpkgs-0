From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twilio-cli: 6.2.4 -> 7.3.0
Date: Wed, 21 Oct 2026 12:20:06 +0000
Message-ID: <569415.c6315745258@nixpkgs.nixlore.dev>
In-Reply-To: <569415@nixpkgs.nixlore.dev>
References: <569415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569415#issuecomment-6315745258
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569415`
Commit: [`e05dc192b4b1977b65059061d2352ee6ca70fe4c`](https://github.com/NixOS/nixpkgs/commit/e05dc192b4b1977b65059061d2352ee6ca70fe4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e05dc192b4b1977b65059061d2352ee6ca70fe4c..pull/569415/head))
Merge: [`1789e11d1c35d8edbee48a90adecb5dcbd8194e0`](https://github.com/NixOS/nixpkgs/commit/1789e11d1c35d8edbee48a90adecb5dcbd8194e0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39598090084/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lvzpdf6ja2ypxwcyf3i1587p4qjy1wml-twilio-cli-7.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jaj6kwgmrkb1bkgjjg7c7afz7jzwpfl5-twilio-cli-7.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mqwi3qmibwr9sqrbzha78q39181nak4d-twilio-cli-7.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- twilio-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- twilio-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- twilio-cli
