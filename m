From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mt32emu-qt: 1.12.2 -> 1.12.3
Date: Sat, 14 Nov 2026 08:19:01 +0000
Message-ID: <587875.c6874434173@nixpkgs.nixlore.dev>
In-Reply-To: <587875@nixpkgs.nixlore.dev>
References: <587875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587875#issuecomment-6874434173
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587875`
Commit: [`55ae426887218329635cb419d7f36ca5e7a85fa3`](https://github.com/NixOS/nixpkgs/commit/55ae426887218329635cb419d7f36ca5e7a85fa3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55ae426887218329635cb419d7f36ca5e7a85fa3..pull/587875/head))
Merge: [`6c422ccc883f3ed38a39453904873bd291af109f`](https://github.com/NixOS/nixpkgs/commit/6c422ccc883f3ed38a39453904873bd291af109f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43574733897/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/22gsdqxydx90npj1dk12ixw4hk6lpv13-mt32emu-qt-1.12.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xbz8qrv794mskmfsbipnd3ifnnm38b8c-mt32emu-qt-1.12.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bak0pqkgjwc3kkjmsa7cp01z3lxk60iw-mt32emu-qt-1.12.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mt32emu-qt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mt32emu-qt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mt32emu-qt
