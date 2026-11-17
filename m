From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dependabot-cli: 1.94.0 -> 1.97.0
Date: Tue, 17 Nov 2026 06:24:27 +0000
Message-ID: <588499.c6940554570@nixpkgs.nixlore.dev>
In-Reply-To: <588499@nixpkgs.nixlore.dev>
References: <588499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588499#issuecomment-6940554570
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588499`
Commit: [`265ef4e8e503c0cc10814528d17f9e62125d945e`](https://github.com/NixOS/nixpkgs/commit/265ef4e8e503c0cc10814528d17f9e62125d945e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/265ef4e8e503c0cc10814528d17f9e62125d945e..pull/588499/head))
Merge: [`b6119d821b5bfe7555a01beb55158fdd5af15e17`](https://github.com/NixOS/nixpkgs/commit/b6119d821b5bfe7555a01beb55158fdd5af15e17)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44007543317/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ljaczyv71bgy687ilxk4dmxiwa26jxx6-dependabot-cli-1.97.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8wipbvyd4ccgb50gb6hkpc6s2krjba8f-dependabot-cli-1.97.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/djg9r0l5ylvfxk6ydxmk4490zxhh1s9y-dependabot-cli-1.97.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dependabot-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dependabot-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dependabot-cli
