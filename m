From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tuya-device-handlers: 0.0.34 -> 2026.12.2
Date: Tue, 24 Nov 2026 07:03:11 +0000
Message-ID: <592093.c7124563472@nixpkgs.nixlore.dev>
In-Reply-To: <592093@nixpkgs.nixlore.dev>
References: <592093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592093#issuecomment-7124563472
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592093`
Commit: [`18f1fc37ec59c2e1ce70aca8d78b046a92692fe1`](https://github.com/NixOS/nixpkgs/commit/18f1fc37ec59c2e1ce70aca8d78b046a92692fe1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/18f1fc37ec59c2e1ce70aca8d78b046a92692fe1..pull/592093/head))
Merge: [`2bfb90f198f9d5476970d49bca296c94c4aea41e`](https://github.com/NixOS/nixpkgs/commit/2bfb90f198f9d5476970d49bca296c94c4aea41e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45343430273/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/41s24ppdk59lvv3jfgz46jjaj4fqm4jr-python3.13-tuya-device-handlers-2026.12.0 \
  /nix/store/z57g62lr7g1834hyvgg358k3j6r3fhyw-python3.14-tuya-device-handlers-2026.12.0-dist \
  /nix/store/4wqmr6s591cfjklvixqz99kl0ch113nd-python3.14-tuya-device-handlers-2026.12.0 \
  /nix/store/mi8gvfz3778fvrhkc8wqrwbbi50wfk0s-python3.13-tuya-device-handlers-2026.12.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6k1xvzy6kq2v9wvwlmdsyqak10lg9wfv-python3.14-tuya-device-handlers-2026.12.0-dist \
  /nix/store/6y45pdk9dr8jw90z1bisl73lsbviv1ci-python3.14-tuya-device-handlers-2026.12.0 \
  /nix/store/kgfsrl8ipiz1adi2yw2r2v76xg7jlmpc-python3.13-tuya-device-handlers-2026.12.0 \
  /nix/store/xswdrrgd1bl98xyp0zb6glqm2js493ym-python3.13-tuya-device-handlers-2026.12.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gsxjjh98ls11lwi5xz3qxyz0wgpgf1k5-python3.14-tuya-device-handlers-2026.12.0 \
  /nix/store/rhnqdyf6kwra64b1hb0j274jbpfqgyc4-python3.13-tuya-device-handlers-2026.12.0-dist \
  /nix/store/01r312wr5h35zvmy91wn5jsdqs3qk9vy-python3.13-tuya-device-handlers-2026.12.0 \
  /nix/store/9rvwxbnfg08d7hhyws4qfidxz0i15f35-python3.14-tuya-device-handlers-2026.12.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.tuya

  :white_check_mark: 2 packages built:

- python314Packages.tuya-device-handlers
- python313Packages.tuya-device-handlers

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.tuya

  :white_check_mark: 2 packages built:

- python314Packages.tuya-device-handlers
- python313Packages.tuya-device-handlers

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.tuya-device-handlers
- python314Packages.tuya-device-handlers
