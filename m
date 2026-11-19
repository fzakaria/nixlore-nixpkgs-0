From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.env-canada: 0.20.7 -> 0.20.8
Date: Thu, 19 Nov 2026 00:46:07 +0000
Message-ID: <589835.c6996108869@nixpkgs.nixlore.dev>
In-Reply-To: <589835@nixpkgs.nixlore.dev>
References: <589835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589835#issuecomment-6996108869
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589835`
Commit: [`48c6584bd08556a74b25895503c3736efa9462cc`](https://github.com/NixOS/nixpkgs/commit/48c6584bd08556a74b25895503c3736efa9462cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48c6584bd08556a74b25895503c3736efa9462cc..pull/589835/head))
Merge: [`7e8eabe0fda039038e0b3b4d77ba6b522f8aeaeb`](https://github.com/NixOS/nixpkgs/commit/7e8eabe0fda039038e0b3b4d77ba6b522f8aeaeb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44427369099/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/70ngcnhi56d72dl78y38al2bhqgwvlcs-python3.13-env-canada-0.20.7 \
  /nix/store/dwfx6zxqm9csrkcws9sqhgbs0la89rlg-python3.13-env-canada-0.20.7-dist \
  /nix/store/x91f3k5dwbnspkzcvxhlfb9ki6q0yzhl-python3.14-env-canada-0.20.7-dist \
  /nix/store/7v0hsqfy2brgid0da8kvxy7vbqzlaa38-python3.14-env-canada-0.20.7 \
  /nix/store/fbqr2dwcvli3xsm1y9mmpn10r91kxzqf-homeassistant-test-environment_canada-2026.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9qd9iz8y7m2b90268axc2ba1p8klf45b-python3.14-env-canada-0.20.7-dist \
  /nix/store/10fcz1rrdpa2rxnhlpd05xspbmi89y5z-python3.13-env-canada-0.20.7-dist \
  /nix/store/vw6jin2c0dlkldl364hgfr91drwjmwlk-homeassistant-test-environment_canada-2026.11.1 \
  /nix/store/nhj1i54aba6r8krdjs8yh5azpprmzm75-python3.14-env-canada-0.20.7 \
  /nix/store/flfhrab13dmb5vx6rb6ag4k9cx3bk0qh-python3.13-env-canada-0.20.7
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.env-canada
- python313Packages.env-canada
- tests.home-assistant-components.environment_canada

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.env-canada
- python314Packages.env-canada
- tests.home-assistant-components.environment_canada

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.env-canada
- python314Packages.env-canada
