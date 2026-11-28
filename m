From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytt: 0.55.4 -> 0.56.0
Date: Sat, 28 Nov 2026 07:22:03 +0000
Message-ID: <594441.c7235890409@nixpkgs.nixlore.dev>
In-Reply-To: <594441@nixpkgs.nixlore.dev>
References: <594441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594441#issuecomment-7235890409
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594441`
Commit: [`9ea8283a621313d45fe578101d123fdb7e58e649`](https://github.com/NixOS/nixpkgs/commit/9ea8283a621313d45fe578101d123fdb7e58e649) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ea8283a621313d45fe578101d123fdb7e58e649..pull/594441/head))
Merge: [`3d7b1fa7d64650e6b87e8d8c41da268c6a1754b6`](https://github.com/NixOS/nixpkgs/commit/3d7b1fa7d64650e6b87e8d8c41da268c6a1754b6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46120454766/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k7rgla520q4i8kpfa9jilqrrnw7rv2fv-ytt-0.56.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g8mjfm3d09wlx1inbxn8001xn6c0dcfa-ytt-0.56.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w47a983f4148qcl59i9999idi4ak96fi-ytt-0.56.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ytt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ytt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ytt
