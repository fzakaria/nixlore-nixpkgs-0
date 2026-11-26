From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emcee: 0.9.0 -> 0.9.1
Date: Thu, 26 Nov 2026 01:50:15 +0000
Message-ID: <593265.c7180187155@nixpkgs.nixlore.dev>
In-Reply-To: <593265@nixpkgs.nixlore.dev>
References: <593265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593265#issuecomment-7180187155
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593265`
Commit: [`a17a27d9388882e178fe58e15c6a4f084c956992`](https://github.com/NixOS/nixpkgs/commit/a17a27d9388882e178fe58e15c6a4f084c956992) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a17a27d9388882e178fe58e15c6a4f084c956992..pull/593265/head))
Merge: [`de20c4905b80b54c02412b713c2a4690b2834808`](https://github.com/NixOS/nixpkgs/commit/de20c4905b80b54c02412b713c2a4690b2834808)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45737596345/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wj34qlklfqxch3f3cnqmsw0nqh49fs43-emcee-0.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/si4j2rn3azrnsafsillwa67lcqk68fvs-emcee-0.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fljm8c7hkl5wm37z3bd8s2qrz6iy82w6-emcee-0.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- emcee

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- emcee

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- emcee
