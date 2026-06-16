From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins: update on 2026-06-15
Date: Tue, 16 Jun 2026 02:03:31 +0000
Message-ID: <531969.c4714166953@nixpkgs.nixlore.dev>
In-Reply-To: <531969@nixpkgs.nixlore.dev>
References: <531969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531969#issuecomment-4714166953
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`7095f96`](https://github.com/Defelo/nixpkgs-review-gha/commit/7095f966ab4fc67ccf3e487ae3c0ce4ab45d4874))

Command: `nixpkgs-review pr 531969`
Commit: [`b7759b11f1bff67b9801d222d5013e47450d24ed`](https://github.com/NixOS/nixpkgs/commit/b7759b11f1bff67b9801d222d5013e47450d24ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7759b11f1bff67b9801d222d5013e47450d24ed..pull/531969/head))
Merge: [`d32621d8c758b646cb38d2b9ef9628767b9531cc`](https://github.com/NixOS/nixpkgs/commit/d32621d8c758b646cb38d2b9ef9628767b9531cc)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/27588975163/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/8f7wpsdbikxyksqhp0bgi10aj8m9igcj-mediainfo.yazi-0-unstable-2026-06-06 \
  /nix/store/gfppi69czpq2sj5mlz0b72cn78azi6ls-starship.yazi-0-unstable-2026-06-14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/sskhb8lw4a3r3dgaphp8zy1hmwxr6n9q-starship.yazi-0-unstable-2026-06-14 \
  /nix/store/cdl29zqk4kb6slwbjyk5gmjc11aavm45-mediainfo.yazi-0-unstable-2026-06-06
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/qh0z9qr7njzvj5lck3xvs72159r8qfkp-mediainfo.yazi-0-unstable-2026-06-06 \
  /nix/store/f9raxs8dc5gqw9jgc6wd91gyapmdmncv-starship.yazi-0-unstable-2026-06-14
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- yaziPlugins.mediainfo
- yaziPlugins.starship

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- yaziPlugins.mediainfo
- yaziPlugins.starship

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- yaziPlugins.mediainfo
- yaziPlugins.starship
