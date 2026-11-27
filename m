From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dns-over-https: 2.3.10 -> 2.4.0
Date: Fri, 27 Nov 2026 04:52:56 +0000
Message-ID: <593755.c7210170034@nixpkgs.nixlore.dev>
In-Reply-To: <593755@nixpkgs.nixlore.dev>
References: <593755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593755#issuecomment-7210170034
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593755`
Commit: [`c5731c6fcf6522e8a46dea42252e5114690d8ec7`](https://github.com/NixOS/nixpkgs/commit/c5731c6fcf6522e8a46dea42252e5114690d8ec7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c5731c6fcf6522e8a46dea42252e5114690d8ec7..pull/593755/head))
Merge: [`81e601d5dfd5adc41d44e185f050c75d9f2b1604`](https://github.com/NixOS/nixpkgs/commit/81e601d5dfd5adc41d44e185f050c75d9f2b1604)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45941273403/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y3mj65bsa1lm9bdd4hyzilcpqqvaixdd-dns-over-https-2.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l3d0am4zlixl1wda2ywwvanzhpfdv5nd-dns-over-https-2.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gfk9r330sdj564y7lzgzgn7pdjxcfs7j-dns-over-https-2.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dns-over-https

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dns-over-https

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dns-over-https
