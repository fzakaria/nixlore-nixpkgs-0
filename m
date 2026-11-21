From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugs: fix the library build on Darwin
Date: Sat, 21 Nov 2026 03:11:01 +0000
Message-ID: <591107.c7056426517@nixpkgs.nixlore.dev>
In-Reply-To: <591107@nixpkgs.nixlore.dev>
References: <591107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591107#issuecomment-7056426517
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591107`
Commit: [`6bbb9b3abdf4b3a54e0b246e4e6b9152f99ae2a5`](https://github.com/NixOS/nixpkgs/commit/6bbb9b3abdf4b3a54e0b246e4e6b9152f99ae2a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6bbb9b3abdf4b3a54e0b246e4e6b9152f99ae2a5..pull/591107/head))
Merge: [`b01691af44ebc491442f32b92e0d8c3f3305068f`](https://github.com/NixOS/nixpkgs/commit/b01691af44ebc491442f32b92e0d8c3f3305068f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44847599789/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c92kh6cfwzyygy66dw56xnciapyc4v5d-microhs-0.15.4.0 \
  /nix/store/44vz7f0vgxp9nzbnf139yvybzn9w12ww-microhs-0.15.4.0-hugs \
  /nix/store/7i4davw5gmb98jhzw8xf1wq3nzza3n09-hugs98-2006-09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y98r42s1ih08sks365iljgb2zldrmbzi-microhs-0.15.4.0 \
  /nix/store/zaffwjvcnh1mhapw1k1kps9qfgp0lj19-microhs-0.15.4.0-hugs \
  /nix/store/cbigc1vb272x3h84a2h5i4qi2gv3j39d-hugs98-2006-09
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/95rr3sxh2bwbxy17g26i9dxav48i3s11-microhs-0.15.4.0 \
  /nix/store/ka7vpd8h2kii16wqlx6kl0pwqdg5370v-hugs98-2006-09 \
  /nix/store/a5mc55nd6pcwcwx8c39hpf7j6qi5mk8b-microhs-0.15.4.0-hugs
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- haskell.compiler.microhs-boot
- microhs (haskell.compiler.microhs)
- hugs

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- haskell.compiler.microhs-boot
- microhs (haskell.compiler.microhs)
- hugs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- microhs (haskell.compiler.microhs)
- haskell.compiler.microhs-boot
- hugs
