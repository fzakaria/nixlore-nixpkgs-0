From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expr: 1.17.8 -> 1.18.1
Date: Sun, 22 Nov 2026 09:18:58 +0000
Message-ID: <591550.c7077070063@nixpkgs.nixlore.dev>
In-Reply-To: <591550@nixpkgs.nixlore.dev>
References: <591550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591550#issuecomment-7077070063
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591550`
Commit: [`2d14eb4775e052996c9478a1c50db7d4b760ba3a`](https://github.com/NixOS/nixpkgs/commit/2d14eb4775e052996c9478a1c50db7d4b760ba3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d14eb4775e052996c9478a1c50db7d4b760ba3a..pull/591550/head))
Merge: [`c75fe47c83fa5e9616780a76f494862fcf84da11`](https://github.com/NixOS/nixpkgs/commit/c75fe47c83fa5e9616780a76f494862fcf84da11)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45006047075/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k9zh1zblpn7wfadsh1q79c1ppvcggfqd-expr-1.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3lj5yddglr02kjgpp65ls6ip55fk3q3r-expr-1.18.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wb5asc3svk3bljf4073iwksni4q7nd68-expr-1.18.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- expr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- expr

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- expr
