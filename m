From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpv: restrict checks to Linux
Date: Sun, 29 Nov 2026 17:37:02 +0000
Message-ID: <595140.c7259830739@nixpkgs.nixlore.dev>
In-Reply-To: <595140@nixpkgs.nixlore.dev>
References: <595140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595140#issuecomment-7259830739
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595140`
Commit: [`83c6dfd7f7f7f6a01eb9f6a4d1034e04c7b2c147`](https://github.com/NixOS/nixpkgs/commit/83c6dfd7f7f7f6a01eb9f6a4d1034e04c7b2c147) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83c6dfd7f7f7f6a01eb9f6a4d1034e04c7b2c147..pull/595140/head))
Merge: [`32b24e020d15d9613bf711c769185b740ccf3fad`](https://github.com/NixOS/nixpkgs/commit/32b24e020d15d9613bf711c769185b740ccf3fad)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46289375834/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/s0wfwi7p7hk2wvmw9yi7431w1jag1yvf-python3.13-mpv-1.0.8-dist \
  /nix/store/k75218lygwf70zcziprz8a8rddq3y03l-python3.13-mpv-1.0.8 \
  /nix/store/v0qiv0p5w5kb8p7440d7w5jphkn0ih38-hydrus-692-doc \
  /nix/store/4nsvwpmvxmh1wh3wgfcjv2hmd0lgn3m6-python3.14-mpv-1.0.8 \
  /nix/store/vbqzm2acfi7q8pb3v2gjyfm4z64c9h95-python3.14-mpv-1.0.8-dist \
  /nix/store/2c8jlvrmicy8l40vp53m65mpi61jdb82-hydrus-692
```
---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- hydrus
- python313Packages.mpv
- python314Packages.mpv
