From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdscribble: 0.26 -> 0.27
Date: Sat, 28 Nov 2026 02:43:42 +0000
Message-ID: <594420.c7232555183@nixpkgs.nixlore.dev>
In-Reply-To: <594420@nixpkgs.nixlore.dev>
References: <594420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594420#issuecomment-7232555183
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594420`
Commit: [`da5423734d3a6dc9f8033fadd74bc70823c19af5`](https://github.com/NixOS/nixpkgs/commit/da5423734d3a6dc9f8033fadd74bc70823c19af5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/da5423734d3a6dc9f8033fadd74bc70823c19af5..pull/594420/head))
Merge: [`4fb13129ea2bf51f43f49be2ec79b5bf43bd34ce`](https://github.com/NixOS/nixpkgs/commit/4fb13129ea2bf51f43f49be2ec79b5bf43bd34ce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46098888017/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3f8lf90x2fkd2kn2mrzar89sfbp9iqmi-mpdscribble-0.27
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w5xz4djvjpfwbbzvn113rg60ajkwfyk3-mpdscribble-0.27
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zc8chw5fpq6s3sc5hs3pp6h196b3kf3b-mpdscribble-0.27
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mpdscribble

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mpdscribble

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mpdscribble
