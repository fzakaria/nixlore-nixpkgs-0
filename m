From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trainer: 0.3.2 -> 0.5.0
Date: Sat, 31 Oct 2026 13:32:12 +0000
Message-ID: <482928.c6544022108@nixpkgs.nixlore.dev>
In-Reply-To: <482928@nixpkgs.nixlore.dev>
References: <482928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482928#issuecomment-6544022108
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 482928 --eval local`
Commit: [`3e48a3443e6d15bcba3df9119b94c2d600256c1f`](https://github.com/NixOS/nixpkgs/commit/3e48a3443e6d15bcba3df9119b94c2d600256c1f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e48a3443e6d15bcba3df9119b94c2d600256c1f..pull/482928/head))
Merge: [`316dbef7fadf3785f1455b9a06d392564e58fc63`](https://github.com/NixOS/nixpkgs/commit/316dbef7fadf3785f1455b9a06d392564e58fc63)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41204842675/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/diqlqgslzmrag3hz8swbkp6f7d26rc9r-python3.13-coqui-tts-trainer-0.4.0-dist \
  /nix/store/qvlh98n71cw4yf4h93wylrl0g9fad9nb-python3.13-coqui-tts-trainer-0.4.0 \
  /nix/store/bf6w6m20g90kicpk7r2svfqjqzlh59ri-python3.14-coqui-tts-trainer-0.4.0-dist \
  /nix/store/gvpi9nr32rvz0wha6x04i7wcrz54hj0i-python3.14-coqui-tts-trainer-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nfkdyp66xz0m4kjyml7zcy1mnkzwsqkg-python3.14-coqui-tts-trainer-0.4.0-dist \
  /nix/store/iyf749p65w15sv5bdx7kfyhv2y1mi3df-python3.13-coqui-tts-trainer-0.4.0 \
  /nix/store/7fww4r2bmnh7lhira90hj6znhcyrixlh-python3.13-coqui-tts-trainer-0.4.0-dist \
  /nix/store/kz77839vvll65ps62gxn5q011gpqq5zk-python3.14-coqui-tts-trainer-0.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/62m3vprzbx09i1vrcnprh7ws8la9dhlw-python3.14-coqui-tts-trainer-0.4.0-dist \
  /nix/store/a3i0hiw2vi4q8jdhhvz52mad2vbj70w3-python3.14-coqui-tts-trainer-0.4.0 \
  /nix/store/nqdlqq785ycmh4qz5mwlivx9viz0xq1w-python3.13-coqui-tts-trainer-0.4.0-dist \
  /nix/store/6cvcr8gdmxsrwrky2mg12l2vhqazxqr7-python3.13-coqui-tts-trainer-0.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.trainer
- python314Packages.trainer

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.trainer
- python313Packages.trainer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.trainer
- python314Packages.trainer
