From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: 0.5.28 -> 0.5.32
Date: Mon, 30 Nov 2026 09:47:56 +0000
Message-ID: <595372.c7274700323@nixpkgs.nixlore.dev>
In-Reply-To: <595372@nixpkgs.nixlore.dev>
References: <595372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595372#issuecomment-7274700323
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595372`
Commit: [`32063421910bae45edc3117bcf7272e074d94992`](https://github.com/NixOS/nixpkgs/commit/32063421910bae45edc3117bcf7272e074d94992) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32063421910bae45edc3117bcf7272e074d94992..pull/595372/head))
Merge: [`76b20a089721ae6430226cd5f4ca85b03dc6b46b`](https://github.com/NixOS/nixpkgs/commit/76b20a089721ae6430226cd5f4ca85b03dc6b46b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46390154459/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sh9r31yp60al1xykdrl1anv97gd5l4dg-rio-0.5.32-terminfo \
  /nix/store/yzrz7ia49mzgrk1i4jk1sqixz4537xjc-rio-0.5.32
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xxqi2f0vdfy3k2dfsxyryb52lgwg82hb-rio-0.5.32-terminfo \
  /nix/store/6zx2zz9b64s62wqbfz3sbg7y39dnc98s-rio-0.5.32
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0azyahjspnpcnyvaf1zppc2lnlk89lip-rio-0.5.32-terminfo \
  /nix/store/d95f2xmvgb8nazc1yz4b15s0kdnr58sn-rio-0.5.32
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rio

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rio

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rio
