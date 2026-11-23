From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gap: enable strictDeps, structuredAttrs, fix reproducibility, modernize
Date: Mon, 23 Nov 2026 20:09:23 +0000
Message-ID: <592193.c7112646322@nixpkgs.nixlore.dev>
In-Reply-To: <592193@nixpkgs.nixlore.dev>
References: <592193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592193#issuecomment-7112646322
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 592193`
Commit: [`21624ce651b3ee0270819ff97e27fd080929e016`](https://github.com/NixOS/nixpkgs/commit/21624ce651b3ee0270819ff97e27fd080929e016) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/21624ce651b3ee0270819ff97e27fd080929e016..pull/592193/head))
Merge: [`f0542ad8548745945809462081c4a572d38a598c`](https://github.com/NixOS/nixpkgs/commit/f0542ad8548745945809462081c4a572d38a598c)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/45228353133/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/mdkbgii774z5glxfzk36bclj06z1jpl2-gap-4.15.1 \
  /nix/store/akckk8llg4smk2jcwfl6lvi23rhab4h0-sage-10.9 \
  /nix/store/vc38zsm9k9gyy6knx176c2hlaj5x9zgf-gap-4.15.1 \
  /nix/store/s8q7sab12i70nyd7x5l570glr8kysplr-sage-10.9 \
  /nix/store/wczsckxbcixqsysa6j6apvd1hz92n3zz-gap-4.15.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/596v4y4jdndaqi7nm8124wfw0a3h470d-gap-4.15.1 \
  /nix/store/ls8cb5yv73crqf8w6288a2sn3yry3vav-gap-4.15.1 \
  /nix/store/c4f7igzxhr9qnfbglqna2y6fmwrg2f8w-sage-10.9 \
  /nix/store/4bg0rc7gg28kjv42mcqiz5gvwlgkivlm-sage-10.9 \
  /nix/store/0llsjfi0dvj0lbkcdmng4bgl7lax0ws2-gap-4.15.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/5f9l1ik0hsdax9a9q81id38grpnlgyam-sage-10.9 \
  /nix/store/5vwb2c86vak41dgk4psbphvcfzwhwgzp-gap-4.15.1 \
  /nix/store/ywa4i445hwgrf4lhnnmls3s95a72b0fb-gap-4.15.1 \
  /nix/store/9fnj8h3vq30j1q8hvqq4c8mwnhmc12f5-sage-10.9 \
  /nix/store/r5ij7rrxanink5wk7ml4w023a8wk2l38-gap-4.15.1
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- gap-full
- gap
- gap-minimal
- sage
- sageWithDoc

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- gap-minimal
- gap-full
- gap
- sage
- sageWithDoc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- gap
- gap-full
- gap-minimal
- sage
- sageWithDoc
