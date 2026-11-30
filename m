From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zircolite: 4.7.1 -> 4.9.0
Date: Mon, 30 Nov 2026 12:01:52 +0000
Message-ID: <595524.c7277846967@nixpkgs.nixlore.dev>
In-Reply-To: <595524@nixpkgs.nixlore.dev>
References: <595524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595524#issuecomment-7277846967
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595524`
Commit: [`982491c3fcf29f43609e0107c6da46215a1bb70d`](https://github.com/NixOS/nixpkgs/commit/982491c3fcf29f43609e0107c6da46215a1bb70d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/982491c3fcf29f43609e0107c6da46215a1bb70d..pull/595524/head))
Merge: [`10e950a0b91e7ca6b07c09a0652a09337844b8c3`](https://github.com/NixOS/nixpkgs/commit/10e950a0b91e7ca6b07c09a0652a09337844b8c3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46413903115/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wmim3zyxinswfwy6kqsqd62ny6fsx5q6-zircolite-4.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5wl7bmn101shwnacwpa0f4mvq19ah9yf-zircolite-4.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2vy66q5w6q9675a53l49p63g5d365d2h-zircolite-4.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zircolite

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zircolite

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zircolite
