From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.theben-conexa-smgw: 0.4.3 -> 0.4.4
Date: Fri, 27 Nov 2026 04:26:37 +0000
Message-ID: <593808.c7209801997@nixpkgs.nixlore.dev>
In-Reply-To: <593808@nixpkgs.nixlore.dev>
References: <593808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593808#issuecomment-7209801997
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593808`
Commit: [`14018a386fe53f458fe3b5a96f47d3f1aff76660`](https://github.com/NixOS/nixpkgs/commit/14018a386fe53f458fe3b5a96f47d3f1aff76660) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14018a386fe53f458fe3b5a96f47d3f1aff76660..pull/593808/head))
Merge: [`5840f370faccaf388c7ff8b01ebbe7975566fd11`](https://github.com/NixOS/nixpkgs/commit/5840f370faccaf388c7ff8b01ebbe7975566fd11)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45939159107/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fmjwn7kzrhsyv3bmznssznik1m1g3ap6-python3.14-theben-conexa-smgw-0.4.4-dist \
  /nix/store/7d6l6cy4jlvb22vkv0lfq6586fhzblcd-python3.14-theben-conexa-smgw-0.4.4 \
  /nix/store/0giybhcx98s33cbbvd8qv9lvqlqk02g8-homeassistant-test-theben_conexa-2026.11.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b332hngx85xs1nkm3zx8wnr4p3dd4sy7-homeassistant-test-theben_conexa-2026.11.3 \
  /nix/store/267q6nqwl4xq8zpbcfpa55iqjc8ivpny-python3.14-theben-conexa-smgw-0.4.4-dist \
  /nix/store/fl1zf2z0gfnap06ryybgbwp4fypcix28-python3.14-theben-conexa-smgw-0.4.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/msf15iwzf47jh3cy3igbiz68k43kx4cr-python3.14-theben-conexa-smgw-0.4.4 \
  /nix/store/jzxqjdznm4hrdxmdb1nlil0rwrplli6b-python3.14-theben-conexa-smgw-0.4.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.theben-conexa-smgw
- tests.home-assistant-components.theben_conexa

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.theben-conexa-smgw
- tests.home-assistant-components.theben_conexa

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- python314Packages.theben-conexa-smgw
