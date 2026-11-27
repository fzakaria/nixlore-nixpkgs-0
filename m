From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bobgen: 0.50.0 -> 0.51.0
Date: Fri, 27 Nov 2026 12:01:10 +0000
Message-ID: <594045.c7217740905@nixpkgs.nixlore.dev>
In-Reply-To: <594045@nixpkgs.nixlore.dev>
References: <594045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594045#issuecomment-7217740905
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594045`
Commit: [`301e99647b6ab05a38c3efc0e811315f93a38e1b`](https://github.com/NixOS/nixpkgs/commit/301e99647b6ab05a38c3efc0e811315f93a38e1b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/301e99647b6ab05a38c3efc0e811315f93a38e1b..pull/594045/head))
Merge: [`fa259c00d05e63ff975ad464f258407f4b6e9889`](https://github.com/NixOS/nixpkgs/commit/fa259c00d05e63ff975ad464f258407f4b6e9889)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45994068623/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i6gfqjy67dlhxlszdnh806qxiyk833dq-bobgen-0.51.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c9g897m2pnalajy2h5fy012rdfdvw3n2-bobgen-0.51.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vj3r144x98csnnhp6kax85hs1ka016h9-bobgen-0.51.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bobgen

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bobgen

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bobgen
