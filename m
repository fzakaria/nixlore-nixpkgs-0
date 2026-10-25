From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacenavd: 1.3.1 -> 1.4
Date: Sun, 25 Oct 2026 09:59:38 +0000
Message-ID: <577698.c6396235308@nixpkgs.nixlore.dev>
In-Reply-To: <577698@nixpkgs.nixlore.dev>
References: <577698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577698#issuecomment-6396235308
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577698`
Commit: [`625b8ba710215ca327e4ba8909bdb8fd04462b3e`](https://github.com/NixOS/nixpkgs/commit/625b8ba710215ca327e4ba8909bdb8fd04462b3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/625b8ba710215ca327e4ba8909bdb8fd04462b3e..pull/577698/head))
Merge: [`62c0287c16b2cf29580f69630e8d90f07f0df0ae`](https://github.com/NixOS/nixpkgs/commit/62c0287c16b2cf29580f69630e8d90f07f0df0ae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40182658650/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r9xfqa7ni0qq6gd780rqz7rhg2di3xwa-spacenavd-1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qys6qccmhm72q7qna49ymj096psmrdgh-spacenavd-1.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0ms0xbbz6kb4a88rnvvkx3k7pmmbqwxw-spacenavd-1.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- spacenavd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- spacenavd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- spacenavd
