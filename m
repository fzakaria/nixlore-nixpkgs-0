From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.earn-e-p1: 0.3.0 -> 0.4.2
Date: Sun, 22 Nov 2026 20:12:09 +0000
Message-ID: <591765.c7085027642@nixpkgs.nixlore.dev>
In-Reply-To: <591765@nixpkgs.nixlore.dev>
References: <591765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591765#issuecomment-7085027642
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591765`
Commit: [`9c87e16a199f8badec20f48e7834ca1e79dbe3da`](https://github.com/NixOS/nixpkgs/commit/9c87e16a199f8badec20f48e7834ca1e79dbe3da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c87e16a199f8badec20f48e7834ca1e79dbe3da..pull/591765/head))
Merge: [`f7b45ea8f4ce7fed73b54959791480b2951f1ff7`](https://github.com/NixOS/nixpkgs/commit/f7b45ea8f4ce7fed73b54959791480b2951f1ff7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45063971521/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0c5j9h8mfgz9p46hwa17fd8vp7sda1dw-homeassistant-test-earn_e_p1-2026.11.2 \
  /nix/store/2l0wf1k5w8b6vl1wicf10j3ik2lmdlb5-python3.14-earn-e-p1-0.4.2-dist \
  /nix/store/h1f93bap48wd44sihpqmzc4vaaixfbcw-python3.13-earn-e-p1-0.4.2-dist \
  /nix/store/f4kx054069lgj5646z97rhnwb5gyysdn-python3.13-earn-e-p1-0.4.2 \
  /nix/store/fxa5s4ivhic2ky974yk7kbxld0klp50g-python3.14-earn-e-p1-0.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2qgzfbhpcn6rpl2r46xcksj73frbll9f-homeassistant-test-earn_e_p1-2026.11.2 \
  /nix/store/5z5d10wi1h7v11ci85hid4g6k137gyi4-python3.13-earn-e-p1-0.4.2 \
  /nix/store/y3hkjxgwp0phg7ycabaflkfxvinxn41d-python3.14-earn-e-p1-0.4.2 \
  /nix/store/lkm62zmxjzdh5ry7mrmaim1k19v1qvrr-python3.13-earn-e-p1-0.4.2-dist \
  /nix/store/hwyvbgb1p3nl145sf9rxhz6fixww0ilc-python3.14-earn-e-p1-0.4.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.earn-e-p1
- python314Packages.earn-e-p1
- tests.home-assistant-components.earn_e_p1

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.earn-e-p1
- python313Packages.earn-e-p1
- tests.home-assistant-components.earn_e_p1

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.earn-e-p1
- python314Packages.earn-e-p1
