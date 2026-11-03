From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-rs: 0.3.1 -> 0.3.2
Date: Tue, 03 Nov 2026 07:01:26 +0000
Message-ID: <578782.c6597514179@nixpkgs.nixlore.dev>
In-Reply-To: <578782@nixpkgs.nixlore.dev>
References: <578782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578782#issuecomment-6597514179
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578782`
Commit: [`ada24634829989f36121226dff910ae796d39013`](https://github.com/NixOS/nixpkgs/commit/ada24634829989f36121226dff910ae796d39013) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ada24634829989f36121226dff910ae796d39013..pull/578782/head))
Merge: [`748f157d0016ca2ab4a0e3afd0c3dbcf857103ad`](https://github.com/NixOS/nixpkgs/commit/748f157d0016ca2ab4a0e3afd0c3dbcf857103ad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41592686139/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wglq82kh5s85sbb7zk95y92r3k08l7fk-tuxedo-rs-0.3.2 \
  /nix/store/rfvkwfb9knk1hcaamr1dzc6n8x8a6sl1-tailor_gui-0.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vxdhp31n7g1jr7carzmvqgvm06i180vw-tailor_gui-0.2.3 \
  /nix/store/kn4r0z7yj1rbnqzy5jxlv346acipgpns-tuxedo-rs-0.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- tuxedo-rs
- tailor-gui

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- tuxedo-rs
- tailor-gui
