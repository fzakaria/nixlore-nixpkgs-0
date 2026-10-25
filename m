From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gokrazy: 0-unstable-2026-09-13 -> 0-unstable-2026-10-20
Date: Sun, 25 Oct 2026 09:00:11 +0000
Message-ID: <578294.c6395685136@nixpkgs.nixlore.dev>
In-Reply-To: <578294@nixpkgs.nixlore.dev>
References: <578294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578294#issuecomment-6395685136
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578294`
Commit: [`3159e309af75337ef453dc23b8a814dac441f372`](https://github.com/NixOS/nixpkgs/commit/3159e309af75337ef453dc23b8a814dac441f372) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3159e309af75337ef453dc23b8a814dac441f372..pull/578294/head))
Merge: [`5615a20a72cddf104290bb478c2d4576b1244501`](https://github.com/NixOS/nixpkgs/commit/5615a20a72cddf104290bb478c2d4576b1244501)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40177862309/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qg4by3glr4mnm18kmvcj3ykgmas24b0w-gokrazy-0-unstable-2026-10-20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wrvbp29k5w0d02ijnh51msr0zvfn5yv6-gokrazy-0-unstable-2026-10-20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xs3vvbscmx2pzb741xk2r1y87ppm5dic-gokrazy-0-unstable-2026-10-20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gokrazy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gokrazy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gokrazy
