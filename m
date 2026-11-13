From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: 0.14.9 -> 0.14.10
Date: Fri, 13 Nov 2026 08:10:37 +0000
Message-ID: <587313.c6847654128@nixpkgs.nixlore.dev>
In-Reply-To: <587313@nixpkgs.nixlore.dev>
References: <587313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587313#issuecomment-6847654128
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587313`
Commit: [`b55ce579950caf43b400d456fb2553a9dbd9fdde`](https://github.com/NixOS/nixpkgs/commit/b55ce579950caf43b400d456fb2553a9dbd9fdde) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b55ce579950caf43b400d456fb2553a9dbd9fdde..pull/587313/head))
Merge: [`c67e3a684275858bf7de72735e579e7b65688faa`](https://github.com/NixOS/nixpkgs/commit/c67e3a684275858bf7de72735e579e7b65688faa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43389564960/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s9qksc1najlmbwp7sxbr9635vqvn1g0z-scli-0.7.5 \
  /nix/store/avnjka1xz9hlps4v20hslhcflrwryn79-signal-cli-0.14.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/10mlc0wy6bc0spqz01jw75q55a6s3qwg-scli-0.7.5 \
  /nix/store/i4q3k2hckqsxrf2ihsnf6akpwqcdz757-signal-cli-0.14.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p4f974h64rkjnkmc79872hjay82yqr6s-scli-0.7.5 \
  /nix/store/qic9hvyj79wlvb6k8r9mf5pjdy5aqjkw-signal-cli-0.14.10
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- signal-cli
- scli

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- signal-cli
- scli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- scli
- signal-cli
