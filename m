From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcpu: 0.16.3 -> 0.16.4
Date: Tue, 03 Nov 2026 04:25:56 +0000
Message-ID: <582440.c6595432476@nixpkgs.nixlore.dev>
In-Reply-To: <582440@nixpkgs.nixlore.dev>
References: <582440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582440#issuecomment-6595432476
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582440`
Commit: [`c911154adbfe77ebfc5939aa621020764397dd02`](https://github.com/NixOS/nixpkgs/commit/c911154adbfe77ebfc5939aa621020764397dd02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c911154adbfe77ebfc5939aa621020764397dd02..pull/582440/head))
Merge: [`ac41efdce22d4b85f209c340ba4c7c29d8408c4f`](https://github.com/NixOS/nixpkgs/commit/ac41efdce22d4b85f209c340ba4c7c29d8408c4f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41576973414/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cdizrsagq6ppy0cbflgikxr334q6lxc5-gotenberg-8.36.0 \
  /nix/store/vlc2mdzgw85ziqh9qd4jrg7lcxkcbw46-pdfcpu-0.16.4 \
  /nix/store/g0skna1xh65imay733znjfq9ciwx02s0-gotenberg-8.36.0-hyphen
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vb9jfcawscsk3a3bn5bs2b3c7zslx18r-pdfcpu-0.16.4 \
  /nix/store/2nqmmm6xp4sc1cbcz6x8k2f7cilvcvwy-gotenberg-8.36.0 \
  /nix/store/rjgkh78y8aa8ds5ycbp7z0mw4k0vjhwj-gotenberg-8.36.0-hyphen
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4p0n6nrsq3l9g9xcfng0hgqqkrsdrffq-pdfcpu-0.16.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- pdfcpu
- gotenberg

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- pdfcpu
- gotenberg

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pdfcpu
