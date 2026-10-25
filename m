From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chatterino7: 7.5.5 -> 2.5.6
Date: Sun, 25 Oct 2026 15:11:19 +0000
Message-ID: <578826.c6399336155@nixpkgs.nixlore.dev>
In-Reply-To: <578826@nixpkgs.nixlore.dev>
References: <578826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578826#issuecomment-6399336155
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 578826`
Commit: [`8d33fb4992709c7a66c2991b3e895d616539786d`](https://github.com/NixOS/nixpkgs/commit/8d33fb4992709c7a66c2991b3e895d616539786d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d33fb4992709c7a66c2991b3e895d616539786d..pull/578826/head))
Merge: [`63c06c4102db9202b63daff623144b7fb1d88ec7`](https://github.com/NixOS/nixpkgs/commit/63c06c4102db9202b63daff623144b7fb1d88ec7)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/40204022722/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/86iszaijmg4si96pgdff9ycspdgixilf-chatterino7-2.5.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/sf53s3nlfmpixv4viv4a33vr2xf4p5n4-chatterino7-2.5.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/f3i4628f1w4772dlpc0dn6jh8b3p6pyx-chatterino7-2.5.6
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- chatterino7

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- chatterino7

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- chatterino7
