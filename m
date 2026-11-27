From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pybraendstofpriser: 2.3.1 -> 2.4.0
Date: Fri, 27 Nov 2026 05:01:53 +0000
Message-ID: <593661.c7210290657@nixpkgs.nixlore.dev>
In-Reply-To: <593661@nixpkgs.nixlore.dev>
References: <593661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593661#issuecomment-7210290657
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593661`
Commit: [`b6fe83ad1e7fe8e54c5f986f97a948da452b8ac2`](https://github.com/NixOS/nixpkgs/commit/b6fe83ad1e7fe8e54c5f986f97a948da452b8ac2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b6fe83ad1e7fe8e54c5f986f97a948da452b8ac2..pull/593661/head))
Merge: [`9c0d46fd825cab4fdf82fa434211577acaf24112`](https://github.com/NixOS/nixpkgs/commit/9c0d46fd825cab4fdf82fa434211577acaf24112)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45942867324/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5q15p8w905z31dc3vz38816pr51j1hgm-python3.13-pybraendstofpriser-2.4.0 \
  /nix/store/2mqxcdgn1hq8mbhhnp7qhfjx0m81fw42-python3.14-pybraendstofpriser-2.4.0 \
  /nix/store/83zaf7df26qh8w8ggjfvamj44fkjvh9f-python3.14-pybraendstofpriser-2.4.0-dist \
  /nix/store/68j8ynsbfdlq45xjzisdbj5f931sbmw9-python3.13-pybraendstofpriser-2.4.0-dist \
  /nix/store/h96bd4ilmijkzjs2pzjpzrvr9vw24qbz-homeassistant-test-fuelprices_dk-2026.11.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j97wn61hz2l54180q08i47g43ndmpphj-python3.13-pybraendstofpriser-2.4.0-dist \
  /nix/store/mj4x7pnbx5i7fxpa1x2vscpc8ngn7wzb-python3.14-pybraendstofpriser-2.4.0 \
  /nix/store/rzgamdxb7i98859zmmg78kd1sk8kqqhg-python3.13-pybraendstofpriser-2.4.0 \
  /nix/store/2a6dv5bznipbl9ghrgj3nxx8aa2s81rm-homeassistant-test-fuelprices_dk-2026.11.3 \
  /nix/store/44cl0d9wq69p1z376lpqaqnh3xw8n61d-python3.14-pybraendstofpriser-2.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wzyin2fzllvng92dd6fmzkgm654lg1j2-python3.13-pybraendstofpriser-2.4.0 \
  /nix/store/zs5h8j3pglmys6zs664j69lx1cig7kcb-python3.14-pybraendstofpriser-2.4.0 \
  /nix/store/hzvppa9n75v1zvqi33gj5lmggz8dd3mc-python3.13-pybraendstofpriser-2.4.0-dist \
  /nix/store/v1fx9rykmjrsq6r9nk6qsgn325vkgqay-python3.14-pybraendstofpriser-2.4.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pybraendstofpriser
- python313Packages.pybraendstofpriser
- tests.home-assistant-components.fuelprices_dk

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.pybraendstofpriser
- python314Packages.pybraendstofpriser
- tests.home-assistant-components.fuelprices_dk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pybraendstofpriser
- python314Packages.pybraendstofpriser
