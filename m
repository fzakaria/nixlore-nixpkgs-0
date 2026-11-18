From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygeosphere-warnings: 0.1.2 -> 0.2.1
Date: Wed, 18 Nov 2026 21:17:14 +0000
Message-ID: <589673.c6991904506@nixpkgs.nixlore.dev>
In-Reply-To: <589673@nixpkgs.nixlore.dev>
References: <589673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589673#issuecomment-6991904506
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589673`
Commit: [`afec21f1a4a1a49e7d07ed86fd0944b5420e6c6e`](https://github.com/NixOS/nixpkgs/commit/afec21f1a4a1a49e7d07ed86fd0944b5420e6c6e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afec21f1a4a1a49e7d07ed86fd0944b5420e6c6e..pull/589673/head))
Merge: [`74ddcd69d5c8c14d5bbd7d26b33468fb1e0eef5b`](https://github.com/NixOS/nixpkgs/commit/74ddcd69d5c8c14d5bbd7d26b33468fb1e0eef5b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44398144603/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qjn6pj447rnpx5qb8jxqzjd54y6qmwwc-python3.14-pygeosphere-warnings-0.2.1-dist \
  /nix/store/xqwpwvpmdbkdmrcs6xhdk6wr62mhkaxf-homeassistant-test-geosphere_austria_warnings-2026.11.1 \
  /nix/store/krr0ynl9axw7arlpsqkzwd0kfnw46qmm-python3.14-pygeosphere-warnings-0.2.1 \
  /nix/store/xyfcp3ly4bqhi6k8zvc11qbw8mxas5j9-python3.13-pygeosphere-warnings-0.2.1 \
  /nix/store/mnhl40mbn8zgrcbi6dyrrxmf11afpyh7-python3.13-pygeosphere-warnings-0.2.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m9ql53nx1gxhhzlzhqy8yamdvkd6m532-python3.14-pygeosphere-warnings-0.2.1-dist \
  /nix/store/vq540cvz7zzqyfx52ln1gx5lg2vs17h1-python3.14-pygeosphere-warnings-0.2.1 \
  /nix/store/7iq0hjbwpanzm4lgbpym8992vnasfb27-homeassistant-test-geosphere_austria_warnings-2026.11.1 \
  /nix/store/09sf6jcj9jhf2l6vqhv3bay8wnkzm014-python3.13-pygeosphere-warnings-0.2.1 \
  /nix/store/9wpy57s4l9qxx4r12vlr7j2rcll8061m-python3.13-pygeosphere-warnings-0.2.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.pygeosphere-warnings
- python314Packages.pygeosphere-warnings
- tests.home-assistant-components.geosphere_austria_warnings

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.pygeosphere-warnings
- python314Packages.pygeosphere-warnings
- tests.home-assistant-components.geosphere_austria_warnings

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.pygeosphere-warnings
- python314Packages.pygeosphere-warnings
