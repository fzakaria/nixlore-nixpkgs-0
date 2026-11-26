From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mt32emu-qt: 1.12.3 -> 1.12.4
Date: Thu, 26 Nov 2026 01:20:19 +0000
Message-ID: <593354.c7179673685@nixpkgs.nixlore.dev>
In-Reply-To: <593354@nixpkgs.nixlore.dev>
References: <593354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593354#issuecomment-7179673685
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593354`
Commit: [`14b57114e744bc3f2067329888fd3e041476a3e8`](https://github.com/NixOS/nixpkgs/commit/14b57114e744bc3f2067329888fd3e041476a3e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14b57114e744bc3f2067329888fd3e041476a3e8..pull/593354/head))
Merge: [`01ec0d6fc9084a674ec74e710c890b128576c478`](https://github.com/NixOS/nixpkgs/commit/01ec0d6fc9084a674ec74e710c890b128576c478)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45734284696/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x1pyqx0lyikl5dzv5llqp5gk9cdf7jq4-mt32emu-qt-1.12.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9kad4gy1c0qbfaw0vz4shk6bw1ysib8f-mt32emu-qt-1.12.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xc47dx8qvdjjf8c6fhwn2sjcgw2nbnay-mt32emu-qt-1.12.4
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
