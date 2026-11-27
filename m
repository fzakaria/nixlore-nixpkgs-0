From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tally: 1.0.81 -> 1.0.82
Date: Fri, 27 Nov 2026 04:02:08 +0000
Message-ID: <593919.c7209466149@nixpkgs.nixlore.dev>
In-Reply-To: <593919@nixpkgs.nixlore.dev>
References: <593919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593919#issuecomment-7209466149
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593919`
Commit: [`61d8403b8b3dce60896ef87151c8631f38433272`](https://github.com/NixOS/nixpkgs/commit/61d8403b8b3dce60896ef87151c8631f38433272) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61d8403b8b3dce60896ef87151c8631f38433272..pull/593919/head))
Merge: [`9a493df239847d4989e61af064d1687780b83c0d`](https://github.com/NixOS/nixpkgs/commit/9a493df239847d4989e61af064d1687780b83c0d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45936651864/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7mijfxfqh6vyvp1p07rsyahcsnjrsa9r-cargo-tally-1.0.82
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mn7pcjn84nva182qf7zbl76dgbpl3ycg-cargo-tally-1.0.82
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/miyylh97m67174pnk2lpbarqaki34vf2-cargo-tally-1.0.82
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-tally

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-tally

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-tally
