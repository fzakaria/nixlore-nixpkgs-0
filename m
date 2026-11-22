From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _9router: 0.5.116 -> 0.5.119
Date: Sun, 22 Nov 2026 09:09:46 +0000
Message-ID: <591567.c7076972392@nixpkgs.nixlore.dev>
In-Reply-To: <591567@nixpkgs.nixlore.dev>
References: <591567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591567#issuecomment-7076972392
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591567`
Commit: [`7066cbfba69e0ef16a1aaa46eeea0b6809606cae`](https://github.com/NixOS/nixpkgs/commit/7066cbfba69e0ef16a1aaa46eeea0b6809606cae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7066cbfba69e0ef16a1aaa46eeea0b6809606cae..pull/591567/head))
Merge: [`e5776efb3cd813a35a43539c8f88ec8edec585bc`](https://github.com/NixOS/nixpkgs/commit/e5776efb3cd813a35a43539c8f88ec8edec585bc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45005271703/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5s4xris6vn1g4bd6w968sg1dbj6qfvqb-9router-0.5.119
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7bahwphx0r7mnc3s7dccgc2m2gbi42fv-9router-0.5.119
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qlsjpby81aqfmbhhwr251fcwvrnxxavj-9router-0.5.119
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- _9router

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- _9router

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- _9router
