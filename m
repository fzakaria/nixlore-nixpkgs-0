From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrent-rakshasa: 0.16.22 -> 0.16.27
Date: Fri, 23 Oct 2026 01:25:48 +0000
Message-ID: <560258.c6355145738@nixpkgs.nixlore.dev>
In-Reply-To: <560258@nixpkgs.nixlore.dev>
References: <560258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560258#issuecomment-6355145738
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 560258`
Commit: [`e5c0b9f420016c6b36dfe2cd6377734e95926409`](https://github.com/NixOS/nixpkgs/commit/e5c0b9f420016c6b36dfe2cd6377734e95926409) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5c0b9f420016c6b36dfe2cd6377734e95926409..pull/560258/head))
Merge: [`6ab130ccd7da7e3b34497ffae36a971af9bb7712`](https://github.com/NixOS/nixpkgs/commit/6ab130ccd7da7e3b34497ffae36a971af9bb7712)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39883449257/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/graim54m8scsyyrf6sz0wpxnfjipllxl-libtorrent-rakshasa-0.16.25
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8xld4x568a3rmgwz5dc959z68kn5a1fl-libtorrent-rakshasa-0.16.25
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ysi47ncc2s3gskygzbqr5h1jhpcqb7xg-libtorrent-rakshasa-0.16.25
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- rtorrent

  :white_check_mark: 1 package built:

- libtorrent-rakshasa

---
### `aarch64-linux`

  :x: 1 package failed to build:

- rtorrent

  :white_check_mark: 1 package built:

- libtorrent-rakshasa

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- rtorrent

  :white_check_mark: 1 package built:

- libtorrent-rakshasa
