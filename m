From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt: modernize
Date: Thu, 20 Aug 2026 04:58:34 +0000
Message-ID: <554566.c5351560983@nixpkgs.nixlore.dev>
In-Reply-To: <554566@nixpkgs.nixlore.dev>
References: <554566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554566#issuecomment-5351560983
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 554566`
Commit: [`f86dd3158cb842699347e32de3c0a631efc38004`](https://github.com/NixOS/nixpkgs/commit/f86dd3158cb842699347e32de3c0a631efc38004) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f86dd3158cb842699347e32de3c0a631efc38004..pull/554566/head))
Merge: [`1f9ce5a723af70aab9b38c163138638dccf472d9`](https://github.com/NixOS/nixpkgs/commit/1f9ce5a723af70aab9b38c163138638dccf472d9)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/32332482038/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/z2yrnmbjf1iny3yd630h46mz78ps2i27-basalt-0.12.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/78p9jp4wjk7d45s8cksk7kz0y9amaj0z-basalt-0.12.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/d0n9fr4lqz7qa90dbpvv9svh62s25gam-basalt-0.12.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- basalt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- basalt

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- basalt
