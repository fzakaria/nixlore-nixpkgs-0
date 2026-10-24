From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spamassassin: enable strictDeps, enable structuredAttrs
Date: Sat, 24 Oct 2026 00:05:43 +0000
Message-ID: <577552.c6377254409@nixpkgs.nixlore.dev>
In-Reply-To: <577552@nixpkgs.nixlore.dev>
References: <577552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577552#issuecomment-6377254409
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 577552`
Commit: [`ffb7624ed17a1d3e5c13a24af69716b23f242645`](https://github.com/NixOS/nixpkgs/commit/ffb7624ed17a1d3e5c13a24af69716b23f242645) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ffb7624ed17a1d3e5c13a24af69716b23f242645..pull/577552/head))
Merge: [`fd8aa1caa1fd3fb899e29393a875ae10f0d8f55f`](https://github.com/NixOS/nixpkgs/commit/fd8aa1caa1fd3fb899e29393a875ae10f0d8f55f)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/40042135108/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/zd63pymfld6y9nnry2j6f47ia2rcbfb3-perl5.42.3-SpamAssassin-4.0.1-devdoc \
  /nix/store/bip47yz6lxpxiyhvf3scx19bn80c8avp-evolution-ews-3.60.2 \
  /nix/store/mhcxrljmgwa0ldq0xpr0x3y4j1nghric-evolution-with-plugins \
  /nix/store/a0n2hlsp4sv5a6ali9yrax5igjdvni2h-evolution-3.60.2 \
  /nix/store/j6f6gjmzgdxiqd9bgvd9h4rbkdbqv9kg-almanah-0.12.4 \
  /nix/store/c8f1j48g31x6v99i8mb77qxapvlxhsr8-evolution-3.60.2-man \
  /nix/store/g9kfndga618drmlqq02qd0zfr1v1xk9x-perl5.42.3-SpamAssassin-4.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/5y9k2j713h65az9kxqq6hy7dqw39mfra-perl5.42.3-SpamAssassin-4.0.1-devdoc \
  /nix/store/hwn3yk2y0giyhlzfg4vj7w8r76n6xzj3-evolution-3.60.2 \
  /nix/store/0a2pn0r0swjm8labk82gfh88g2kivzg3-perl5.42.3-SpamAssassin-4.0.1 \
  /nix/store/s23lq8gq8vfihvy6pz0iq5rrs3fqbvn5-evolution-3.60.2-man \
  /nix/store/lbj8bwfwywr8rgv0iiwbzwx94442cc4v-almanah-0.12.4 \
  /nix/store/99laln32lbv33jncg9mc2qjrr83v473q-evolution-with-plugins \
  /nix/store/hlp4si38s9rnvfgayx1k16savwlwjrzr-evolution-ews-3.60.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/fv25ihqa15lgz1vma05hv2s029f8i9fm-perl5.42.3-SpamAssassin-4.0.1-devdoc \
  /nix/store/hvkasq16p5cjyfjpcvdsk5rrvwra71li-perl5.42.3-SpamAssassin-4.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- evolution
- evolution-ews
- spamassassin
- evolutionWithPlugins
- almanah

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- evolution
- almanah
- spamassassin
- evolution-ews
- evolutionWithPlugins

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- spamassassin
