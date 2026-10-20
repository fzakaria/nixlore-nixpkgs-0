From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eurotronic-cometblue-ha: 1.4.0 -> 2.0.0
Date: Tue, 20 Oct 2026 02:22:06 +0000
Message-ID: <575158.c6281841693@nixpkgs.nixlore.dev>
In-Reply-To: <575158@nixpkgs.nixlore.dev>
References: <575158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575158#issuecomment-6281841693
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575158`
Commit: [`53edfc8fb73a0ff0b707121b7d8ba300d4e106a2`](https://github.com/NixOS/nixpkgs/commit/53edfc8fb73a0ff0b707121b7d8ba300d4e106a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53edfc8fb73a0ff0b707121b7d8ba300d4e106a2..pull/575158/head))
Merge: [`44114d22107dcb23b9c9a10e72b7f418a2ffa7cf`](https://github.com/NixOS/nixpkgs/commit/44114d22107dcb23b9c9a10e72b7f418a2ffa7cf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39357855307/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z9y5ca0ldycix9v77kcxb61h06shnpm9-python3.13-eurotronic-cometblue-ha-2.0.0-dist \
  /nix/store/3a1i1y0pncgql8yaj6qcimfwk1gysgh5-python3.13-eurotronic-cometblue-ha-2.0.0 \
  /nix/store/b2598a1k2s38bih9d23lcly0q7si3bws-python3.14-eurotronic-cometblue-ha-2.0.0 \
  /nix/store/vs598h0fhwprya89r04ka2bqh9r8nq67-python3.14-eurotronic-cometblue-ha-2.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/40432x0svs3pwyw6knfq9lvjah8xjx4y-python3.14-eurotronic-cometblue-ha-2.0.0-dist \
  /nix/store/i5cgwyk5f1jh1z4cwmfys8lg5zwv71iv-python3.13-eurotronic-cometblue-ha-2.0.0 \
  /nix/store/n3npwwrpd3fs0di7259ypjbl82dps5vy-python3.13-eurotronic-cometblue-ha-2.0.0-dist \
  /nix/store/spmkrp46syishl3rdvbhhkw83rxnycza-python3.14-eurotronic-cometblue-ha-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m5pz07qg7iq3zhfn8ii5whh3wmwx5hwj-python3.13-eurotronic-cometblue-ha-2.0.0 \
  /nix/store/gwkf4a971344m8sj2b4zq9z17sa4fpak-python3.14-eurotronic-cometblue-ha-2.0.0 \
  /nix/store/4iag6qbk05p6b9dl5qa1z5lp9zlrf1sk-python3.13-eurotronic-cometblue-ha-2.0.0-dist \
  /nix/store/6xjcgfcrcy6gg7h8vn5hjgsj70w2nyis-python3.14-eurotronic-cometblue-ha-2.0.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.eurotronic_cometblue

  :white_check_mark: 2 packages built:

- python313Packages.eurotronic-cometblue-ha
- python314Packages.eurotronic-cometblue-ha

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.eurotronic_cometblue

  :white_check_mark: 2 packages built:

- python314Packages.eurotronic-cometblue-ha
- python313Packages.eurotronic-cometblue-ha

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.eurotronic-cometblue-ha
- python314Packages.eurotronic-cometblue-ha
