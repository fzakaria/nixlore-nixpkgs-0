From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powershell: 7.6.9 -> 7.7.0
Date: Sun, 15 Nov 2026 01:36:09 +0000
Message-ID: <588019.c6887390378@nixpkgs.nixlore.dev>
In-Reply-To: <588019@nixpkgs.nixlore.dev>
References: <588019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588019#issuecomment-6887390378
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588019`
Commit: [`be0e027fb0d4044f54ef82b196196182d3fabf63`](https://github.com/NixOS/nixpkgs/commit/be0e027fb0d4044f54ef82b196196182d3fabf63) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be0e027fb0d4044f54ef82b196196182d3fabf63..pull/588019/head))
Merge: [`0dadf08a0112f9370bfcf6e06b6b7d9d443a56ce`](https://github.com/NixOS/nixpkgs/commit/0dadf08a0112f9370bfcf6e06b6b7d9d443a56ce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43656787922/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p10lwdpg6j5hkh3vcpy17jd3526pksiv-ilspycmd-9.1 \
  /nix/store/1q5fa69q5zbxq8n0bapg7f3lqchsb53b-windmill-1.839.0 \
  /nix/store/zqg7y6hga9gfqvizd8b8fw595ivkr670-piliplus-2.2.0.2 \
  /nix/store/krv8h38d3xi7lhlriyb72gm5f3957hj3-piliplus-2.2.0.2-pubcache \
  /nix/store/l2gpzr8dk00aj2svqrh0mcccfpsf8l5m-piliplus-2.2.0.2-debug \
  /nix/store/897fn1ah95ggcf4mb9pr1pjmfmbirnwn-powershell-editor-services-4.7.0 \
  /nix/store/4pkf9j214iz3qlf8g4asf9jl64hbg847-powershell-7.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bzijkxl6qggr2c9iq8ircillnbfpcy3g-ilspycmd-9.1 \
  /nix/store/8gqn7n2s84pcqrg6303n051icqg2b7if-powershell-editor-services-4.7.0 \
  /nix/store/g7rrqns2frk7alcrambbg0nfrhxw7x11-windmill-1.839.0 \
  /nix/store/9r30zd29vi2a46852fsrzhnhi4xdl13v-piliplus-2.2.0.2 \
  /nix/store/mph0i48zrbyx8n2fqb7kfwp47jhq9vb2-piliplus-2.2.0.2-debug \
  /nix/store/gcdkncjy75b1wwhm1yijdcgjljff5dl4-piliplus-2.2.0.2-pubcache \
  /nix/store/lqlh127w29xwvlwhkbfzdi5l7bcagg8m-powershell-7.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ci08zwfmn8pz9hdylmfqj9yxmnpq4jlh-powershell-7.7.0
```
---
### `x86_64-linux`

  :x: 10 packages failed to build:

- atomic-operator
- knowsmore
- evil-winrm-py
- netexec
- python313Packages.psrpcore
- python313Packages.pypsrp
- python314Packages.psrpcore
- python314Packages.pypsrp
- ssh-mitm
- adscan

  :white_check_mark: 5 packages built:

- ilspycmd
- powershell
- powershell-editor-services
- windmill
- piliplus

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- atomic-operator
- knowsmore
- evil-winrm-py
- netexec
- python313Packages.psrpcore
- python313Packages.pypsrp
- python314Packages.psrpcore
- python314Packages.pypsrp
- ssh-mitm
- adscan

  :white_check_mark: 5 packages built:

- ilspycmd
- powershell
- powershell-editor-services
- windmill
- piliplus

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- ilspycmd
- powershell-editor-services

  :white_check_mark: 1 package built:

- powershell
