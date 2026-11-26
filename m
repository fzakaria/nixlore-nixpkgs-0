From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgpkg: 0.49.0 -> 0.49.2
Date: Thu, 26 Nov 2026 04:17:29 +0000
Message-ID: <592779.c7182465079@nixpkgs.nixlore.dev>
In-Reply-To: <592779@nixpkgs.nixlore.dev>
References: <592779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592779#issuecomment-7182465079
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592779`
Commit: [`30f0246abfd6c5af21eeaaef9d310ac56c295483`](https://github.com/NixOS/nixpkgs/commit/30f0246abfd6c5af21eeaaef9d310ac56c295483) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30f0246abfd6c5af21eeaaef9d310ac56c295483..pull/592779/head))
Merge: [`b4a9f49184b0b1ded14e5013d4e7192d2c365a7e`](https://github.com/NixOS/nixpkgs/commit/b4a9f49184b0b1ded14e5013d4e7192d2c365a7e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45752739932/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qapxsmg4g3yn5xnhhxgwp83wmzda31r6-imgpkg-0.49.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rxw9jkaiznivl5h8qnmq112wz1vkjwwg-imgpkg-0.49.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7zsz7zl6pz3gjli53318y7s3innkl5ym-imgpkg-0.49.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- imgpkg

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- imgpkg

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- imgpkg
