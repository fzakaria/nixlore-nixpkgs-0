From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudev: 3.3.0 -> 3.3.1
Date: Sun, 06 Dec 2026 05:31:22 +0000
Message-ID: <598160.c7452350862@nixpkgs.nixlore.dev>
In-Reply-To: <598160@nixpkgs.nixlore.dev>
References: <598160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598160#issuecomment-7452350862
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 598160`
Commit: [`6c94af583031ec7310b200d338d979898958e8f3`](https://github.com/NixOS/nixpkgs/commit/6c94af583031ec7310b200d338d979898958e8f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c94af583031ec7310b200d338d979898958e8f3..pull/598160/head))
Merge: [`243342470abcf272937ff70610773f9742c64b8c`](https://github.com/NixOS/nixpkgs/commit/243342470abcf272937ff70610773f9742c64b8c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47612765661/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9n2y873d9d740i50r978bwswqkrbhgyw-flrig-2.0.12 \
  /nix/store/q2nd3mqpzcwfxgkx7kpicwkhq6gmjywq-elogind-255.27 \
  /nix/store/kp22gj0a40psrrpb3wha58lvq6ihvbja-gardendevd-0.2 \
  /nix/store/kc80xbqyz095lcfhawq69r820pyph6j3-elogind-255.27-lib \
  /nix/store/9r557paz40jrk272x5w6z2i94069m0im-ardopc-20210828 \
  /nix/store/8481rxrkrv1427bcxj7mjfaqzwwmlwws-elogind-255.27-dev \
  /nix/store/skj9f9hzp65ap87dcqrld9436xwy9hk9-eudev-3.3.1
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- intel-oneapi-toolkit
- llama-cpp-sycl

  :white_check_mark: 5 packages built:

- eudev
- elogind
- gardendevd
- flrig
- ardopc
