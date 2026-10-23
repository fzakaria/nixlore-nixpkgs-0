From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: 6.19 -> 6.20
Date: Fri, 23 Oct 2026 22:21:50 +0000
Message-ID: <577610.c6375902062@nixpkgs.nixlore.dev>
In-Reply-To: <577610@nixpkgs.nixlore.dev>
References: <577610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577610#issuecomment-6375902062
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577610`
Commit: [`87babc3eca037541e327ec14e54b2f15df4c3120`](https://github.com/NixOS/nixpkgs/commit/87babc3eca037541e327ec14e54b2f15df4c3120) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87babc3eca037541e327ec14e54b2f15df4c3120..pull/577610/head))
Merge: [`a44519d99dcf0821ff1d198c58af2e3b90296bd4`](https://github.com/NixOS/nixpkgs/commit/a44519d99dcf0821ff1d198c58af2e3b90296bd4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40032535552/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0sk1rd82wa0w2y8v5xvv7jb5m0jyk1qa-man-pages-6.20 \
  /nix/store/0f5kmpfxrhkxpxahyr4s0g7vb0pbwk69-man-pages-6.20-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x62z9jgind655l97zz9ja5y9whws3jdx-man-pages-6.20 \
  /nix/store/kr04szbnx34wl1nahg8n3kdsyd5d9swp-man-pages-6.20-man
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aydh6ci8gq2r7qmxzhdj18503d6y5pjn-man-pages-6.20 \
  /nix/store/d80fichl28rky5gbp3jhliqjkrsvwk9x-man-pages-6.20-man
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- man-pages

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- man-pages

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- man-pages
