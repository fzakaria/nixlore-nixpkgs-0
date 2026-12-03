From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.5.12 -> 6.5.13
Date: Thu, 03 Dec 2026 00:26:40 +0000
Message-ID: <596860.c7363197252@nixpkgs.nixlore.dev>
In-Reply-To: <596860@nixpkgs.nixlore.dev>
References: <596860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596860#issuecomment-7363197252
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596860`
Commit: [`ad7feaa68d9a3345815d4a7a39e6ebd707b34101`](https://github.com/NixOS/nixpkgs/commit/ad7feaa68d9a3345815d4a7a39e6ebd707b34101) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad7feaa68d9a3345815d4a7a39e6ebd707b34101..pull/596860/head))
Merge: [`083599b77c3701c0694948d93ca85e5a7db4e6c5`](https://github.com/NixOS/nixpkgs/commit/083599b77c3701c0694948d93ca85e5a7db4e6c5)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/47000776113/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/s6gc6jcsza2b3gv99hbql5ya8pg8h3yg-nmapautomator-0-unstable-2021-04-10 \
  /nix/store/f11hjnpw7nwr8zq8a43mwsjc2m8k35py-metasploit-framework-6.5.13 \
  /nix/store/v4p6ac1wx4rsbskka0arn1b0y47h2j27-armitage-1.0-unstable-2022-12-05 \
  /nix/store/j7y1x4sckp20y709syasidpf76cy9fhl-msfpc-1.4.5 \
  /nix/store/7wv7jsmd9m1pd4yvm5f5y0hrwylaz5qd-social-engineer-toolkit-8.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/qfx1wsimg7qkp8vp0b7i9ngiai1y8qnc-nmapautomator-0-unstable-2021-04-10 \
  /nix/store/v6mcm174njgs1pjdmha5qqlyj6d01846-social-engineer-toolkit-8.0.3 \
  /nix/store/6izsz588j92sfk3k4rxng438jfy10kx6-msfpc-1.4.5 \
  /nix/store/hl9af69h5ca438g2q9h5vp72fp0awhn6-metasploit-framework-6.5.13 \
  /nix/store/j51wjcrsp86b5dy4zkgn3gg28713braz-armitage-1.0-unstable-2022-12-05
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/fd1wizrlj1k4bzvxb523ncg3hhkwi8dd-metasploit-framework-6.5.13 \
  /nix/store/pg8l4s9k1jhb4vlla49qbv172rppg04x-armitage-1.0-unstable-2022-12-05 \
  /nix/store/2a3x5nk1b63smk8n96d8x9qj0yzfi0pw-msfpc-1.4.5 \
  /nix/store/4jnxy2lh2d5kmxswby87gbv70zpjf5d3-social-engineer-toolkit-8.0.3 \
  /nix/store/lh298apwfsjd6f8skyf9za3a711daqsy-nmapautomator-0-unstable-2021-04-10
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- metasploit
- msfpc
- nmapautomator
- armitage
- social-engineer-toolkit

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- metasploit
- nmapautomator
- msfpc
- armitage
- social-engineer-toolkit

---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 5 packages built:

- armitage
- metasploit
- msfpc
- nmapautomator
- social-engineer-toolkit
