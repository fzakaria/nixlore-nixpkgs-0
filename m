From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xandikos: 0.4.9 -> 0.4.11
Date: Sat, 24 Oct 2026 23:43:29 +0000
Message-ID: <577872.c6391013280@nixpkgs.nixlore.dev>
In-Reply-To: <577872@nixpkgs.nixlore.dev>
References: <577872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577872#issuecomment-6391013280
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577872`
Commit: [`22e2063af38160d8ec1e01db098ddbdb84b81bce`](https://github.com/NixOS/nixpkgs/commit/22e2063af38160d8ec1e01db098ddbdb84b81bce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22e2063af38160d8ec1e01db098ddbdb84b81bce..pull/577872/head))
Merge: [`a5aacb7817c0f5ac5c5be50344e01d97de0c9cc3`](https://github.com/NixOS/nixpkgs/commit/a5aacb7817c0f5ac5c5be50344e01d97de0c9cc3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40143216765/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rr1sa4syrclpwbcy08q1c7v0g4x0d877-python3.14-caldav-3.4.0-dist \
  /nix/store/fzwdwmdlb5l4p83kg9qka1xx0dqgsvcm-errands-46.2.10 \
  /nix/store/0ydwbiisbjx31wi65v1kval5a3mrzga1-pimsync-0.6.0 \
  /nix/store/hb5srvc3j9g0xmgmhla2lbp62rkaac70-open-web-calendar-1.51 \
  /nix/store/7s41g0h8yr1dp6ma57hrhx9lwrmnx7jq-open-web-calendar-1.51-dist \
  /nix/store/5m5zidg3f3dm05qwvagw67qpqr5021sn-python3.13-caldav-3.4.0 \
  /nix/store/mvjxfniz5i0dkd7rxh0v5kmwcjc5c3ps-calendar-cli-1.0.3-dist \
  /nix/store/rvy8kjh2dpx4gx83wp9sv779s5dvlsdi-python3.14-caldav-3.4.0 \
  /nix/store/ywnkisa2ws90fi8mx60vy71541h5s6sh-homeassistant-test-caldav-2026.10.2 \
  /nix/store/2xwdymscy74nvivsp2w4wcjf37jdfjzr-python3.13-caldav-3.4.0-dist \
  /nix/store/0mxhl5s8y0q7w0wxb34pf0rm4bm2grmm-xandikos-0.4.10 \
  /nix/store/b8ni99a9ggal676230f9irmd0430pric-calendar-cli-1.0.3 \
  /nix/store/9znrmlf0qdwksncq7vx8v19j1cb7pphx-gtg-0.6.1 \
  /nix/store/rf3xk71zawycf9fi5vl2f6233i9abmkz-xandikos-0.4.10-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/srazrrm02m17yq7wb5vvq209wqv8dx7c-python3.13-caldav-3.4.0-dist \
  /nix/store/15da9zcyn13r9mapb4cl8z3cf6lib77d-python3.14-caldav-3.4.0-dist \
  /nix/store/5bgndlm2n89aqa9r3m0418201xgi1nzg-errands-46.2.10 \
  /nix/store/5jqada6kmxla9v6172kn4pcc5splgagc-gtg-0.6.1 \
  /nix/store/7abkk9sdqqhrkzr6b5klp5lwgx324ar0-calendar-cli-1.0.3-dist \
  /nix/store/xidv6da60pn4hsm3dwrw1xsllrlz4lrg-python3.14-caldav-3.4.0 \
  /nix/store/9zpv1wbknpirg24bi331ss9cm82vhfkz-xandikos-0.4.10-dist \
  /nix/store/c4r0d112f8xc6pyhcb0905v8xlcm8bjh-calendar-cli-1.0.3 \
  /nix/store/9y1il0i2pzhhfvnz9l8a5yr3ha3d6qkr-open-web-calendar-1.51-dist \
  /nix/store/2hkklhh29cj9d6dqrr1vsak7ibn5z6v8-homeassistant-test-caldav-2026.10.2 \
  /nix/store/dkyvn01skxgr61ms3zl2a1fcd42y3v4b-pimsync-0.6.0 \
  /nix/store/jfqvm1gh2ppr6xmr9bl1pxjnn0nkyzz7-xandikos-0.4.10 \
  /nix/store/7mqz9b6k2q8r631p5fgnpw0isj9fl5y9-open-web-calendar-1.51 \
  /nix/store/l1kd6cw79ng81j8g507mqsp4zzk8fnmb-python3.13-caldav-3.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- calendar-cli
- gtg
- pimsync
- open-web-calendar
- python314Packages.caldav
- errands
- xandikos
- python313Packages.caldav
- tests.home-assistant-components.caldav

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- calendar-cli
- open-web-calendar
- pimsync
- gtg
- python314Packages.caldav
- errands
- xandikos
- python313Packages.caldav
- tests.home-assistant-components.caldav

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- calendar-cli
- pimsync
- python313Packages.caldav
- python314Packages.caldav
- xandikos
