From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxbox: 3.8.1 -> 3.9.1
Date: Sun, 29 Nov 2026 05:44:40 +0000
Message-ID: <594849.c7251433806@nixpkgs.nixlore.dev>
In-Reply-To: <594849@nixpkgs.nixlore.dev>
References: <594849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594849#issuecomment-7251433806
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594849`
Commit: [`3e2f48ca1b6fd0307fb5094521a7ca8a884b82d8`](https://github.com/NixOS/nixpkgs/commit/3e2f48ca1b6fd0307fb5094521a7ca8a884b82d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e2f48ca1b6fd0307fb5094521a7ca8a884b82d8..pull/594849/head))
Merge: [`9ca4491a6090ee12f53095cbe7efc8b14585432e`](https://github.com/NixOS/nixpkgs/commit/9ca4491a6090ee12f53095cbe7efc8b14585432e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46230293359/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rzg4slxpr8cpzq3k9y393nawxjfm101l-tuxbox-3.9.1-dist \
  /nix/store/r4qxagii7ibhh68z1r38j3pfpfskmnnv-tuxbox-3.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2mgq6yifdxs0iarkjl4lfhaz7a5i7msr-tuxbox-3.9.1-dist \
  /nix/store/q381qag2dkj0kdv10q6lzcmwdpyif2y4-tuxbox-3.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tuxbox

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tuxbox
