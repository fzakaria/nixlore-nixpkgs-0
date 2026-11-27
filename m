From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripwire: 0.6.10 -> 0.7.0
Date: Fri, 27 Nov 2026 04:45:02 +0000
Message-ID: <593782.c7210064127@nixpkgs.nixlore.dev>
In-Reply-To: <593782@nixpkgs.nixlore.dev>
References: <593782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593782#issuecomment-7210064127
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593782`
Commit: [`27ad6af477766067d5c020721b2e537ac38fa38e`](https://github.com/NixOS/nixpkgs/commit/27ad6af477766067d5c020721b2e537ac38fa38e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27ad6af477766067d5c020721b2e537ac38fa38e..pull/593782/head))
Merge: [`d51bb5be7494c100ca74f583740570e0cf760d4e`](https://github.com/NixOS/nixpkgs/commit/d51bb5be7494c100ca74f583740570e0cf760d4e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45939924985/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c5582175x1qijq10sqmjgjq8cxxrld3f-ripwire-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kxxq3ppb8pd3ilqw6p535pddnr461vsd-ripwire-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1nqii5gj60mh97bfp8g64wcgzmg364wf-ripwire-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ripwire

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ripwire

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ripwire
