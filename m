From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jactionlint: 2.6.0 -> 2.7.0
Date: Sun, 29 Nov 2026 00:03:53 +0000
Message-ID: <594781.c7247848870@nixpkgs.nixlore.dev>
In-Reply-To: <594781@nixpkgs.nixlore.dev>
References: <594781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594781#issuecomment-7247848870
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594781`
Commit: [`569e9745116ff9453c4ae6c8dd027ef7bcf7167c`](https://github.com/NixOS/nixpkgs/commit/569e9745116ff9453c4ae6c8dd027ef7bcf7167c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/569e9745116ff9453c4ae6c8dd027ef7bcf7167c..pull/594781/head))
Merge: [`26bd563a592e909f41ddbe99f41a83501300a3c5`](https://github.com/NixOS/nixpkgs/commit/26bd563a592e909f41ddbe99f41a83501300a3c5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46203750512/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3w3rmryrd0s1ivbpb7gh165ygnayffby-jactionlint-2.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sy1pfp4fc0afpd1sv2g1gapmjmgn35i4-jactionlint-2.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qzgjzy74bhd2311y5qa6bdkn0q76yidi-jactionlint-2.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jactionlint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jactionlint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jactionlint
