From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] partclone: 0.3.52 -> 0.3.53
Date: Wed, 11 Nov 2026 10:19:50 +0000
Message-ID: <586652.c6793228748@nixpkgs.nixlore.dev>
In-Reply-To: <586652@nixpkgs.nixlore.dev>
References: <586652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586652#issuecomment-6793228748
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586652`
Commit: [`89d80dcf052d65c4ab95dc7312918f0afd510694`](https://github.com/NixOS/nixpkgs/commit/89d80dcf052d65c4ab95dc7312918f0afd510694) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89d80dcf052d65c4ab95dc7312918f0afd510694..pull/586652/head))
Merge: [`70eb9c095759bfbd09ed4128d493a391ee7ee426`](https://github.com/NixOS/nixpkgs/commit/70eb9c095759bfbd09ed4128d493a391ee7ee426)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43002112764/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hrj6wv6xan4n7xz80is4wnchv3zab169-unblob-26.6.4-dist \
  /nix/store/4fmb1xcyqlc9603gnrzl7mlpd8c3riav-unblob-26.6.4 \
  /nix/store/z80y9s2zhmlsgni8fxd32zmb4mr01zpq-partclone-0.3.53
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6r48ihj4yb6n7qf956jqnv6zxvmf0yzw-partclone-0.3.53 \
  /nix/store/g4by18zfnlcw3nyqq4w5cl8qs6c0pynx-unblob-26.6.4-dist \
  /nix/store/g85fhqr9pdcr7bmpzm27hmgh80dlp1p5-unblob-26.6.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- partclone
- unblob

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- partclone
- unblob
