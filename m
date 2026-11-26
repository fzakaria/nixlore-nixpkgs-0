From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: 0.43.1 -> 0.43.2
Date: Thu, 26 Nov 2026 04:33:50 +0000
Message-ID: <592758.c7182704103@nixpkgs.nixlore.dev>
In-Reply-To: <592758@nixpkgs.nixlore.dev>
References: <592758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592758#issuecomment-7182704103
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592758`
Commit: [`d457847b1ec3a9521cb9f56fe605a8037ab22ada`](https://github.com/NixOS/nixpkgs/commit/d457847b1ec3a9521cb9f56fe605a8037ab22ada) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d457847b1ec3a9521cb9f56fe605a8037ab22ada..pull/592758/head))
Merge: [`eaccd971c11751b1d232f6746a7510cc3ac115eb`](https://github.com/NixOS/nixpkgs/commit/eaccd971c11751b1d232f6746a7510cc3ac115eb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45754163813/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/78my0i7vp3m7y6xds594zjkfv27b62g0-kubo-0.43.2 \
  /nix/store/5d9bzidcscjryh6mi23h5fm8aidsrzh6-kubo-0.43.2-systemd_unit \
  /nix/store/jlam3raalwkrn340cvjbix19g86hphkc-python3.13-ipwhl-1.1.0 \
  /nix/store/87vr35g0wwr2gyqkyy95iydl0g3y3yxk-python3.13-ipwhl-1.1.0-dist \
  /nix/store/sjmp52bw51gnb5x2p1wl569g3idph3qg-python3.14-ipwhl-1.1.0-dist \
  /nix/store/pns96iff30gbmhwg9zw3r9rdwmddj3cq-kubo-0.43.2-systemd_unit_hardened \
  /nix/store/149r88qdc49riz1nak0rj0jymvn9v16r-python3.14-ipwhl-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h3zy3kgnpqcjd8a01aviz8z765kjih0k-python3.13-ipwhl-1.1.0-dist \
  /nix/store/7gyyiq9zq685b19n33ydrg3ylbl9al22-python3.14-ipwhl-1.1.0 \
  /nix/store/g7j1vwm3jnxgkl5kbw1jc7xfylqn865g-kubo-0.43.2-systemd_unit_hardened \
  /nix/store/jh8dclix03fwc5rdhikzqripq9v3g14z-kubo-0.43.2 \
  /nix/store/yyqdyjxhw3zvxvfp55x78pyzv3gw85gm-kubo-0.43.2-systemd_unit \
  /nix/store/jxv8yfs0fk9il2g1c975l56yiiwdziwk-python3.14-ipwhl-1.1.0-dist \
  /nix/store/vq1m8amfw80mvm4dvkaxvfjm315w6jhn-python3.13-ipwhl-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lxnl4ha92mdhxqkg1wf9683ls4lnqdk8-kubo-0.43.2-systemd_unit_hardened \
  /nix/store/hyd0q8acbmqnd169wz9mf2d0n70z2xld-kubo-0.43.2-systemd_unit \
  /nix/store/hvmghas6j4w64wp089lfbv24z6j6j2gw-python3.13-ipwhl-1.1.0 \
  /nix/store/hyhnjiczz16ibjy7q5mfpd5nm7hf76zz-python3.14-ipwhl-1.1.0-dist \
  /nix/store/wqdsshi5yh17c2m6zxz2lrl1qs4grsck-python3.13-ipwhl-1.1.0-dist \
  /nix/store/9rm0arzwkvvrc1in0a2k16w786sslp8m-kubo-0.43.2 \
  /nix/store/396l51z82pvq2dp7g697lm2n80hhyhkb-python3.14-ipwhl-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- kubo
- python313Packages.ipwhl
- python314Packages.ipwhl

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- kubo
- python313Packages.ipwhl
- python314Packages.ipwhl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- kubo
- python313Packages.ipwhl
- python314Packages.ipwhl
