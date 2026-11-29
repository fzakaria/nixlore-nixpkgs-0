From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-synologydsm-api: 2.12.0 -> 2.12.2
Date: Sun, 29 Nov 2026 23:48:19 +0000
Message-ID: <595232.c7264739028@nixpkgs.nixlore.dev>
In-Reply-To: <595232@nixpkgs.nixlore.dev>
References: <595232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595232#issuecomment-7264739028
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595232`
Commit: [`1fac2bc6de273305a58a3040e7f632e83a6df2fe`](https://github.com/NixOS/nixpkgs/commit/1fac2bc6de273305a58a3040e7f632e83a6df2fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1fac2bc6de273305a58a3040e7f632e83a6df2fe..pull/595232/head))
Merge: [`0e66941a9400edae3a5b31f59d77bca1362d6614`](https://github.com/NixOS/nixpkgs/commit/0e66941a9400edae3a5b31f59d77bca1362d6614)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46324833066/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/56fxmp6kwpidrk7d432rhd960fbjj588-homeassistant-test-synology_dsm-2026.11.3 \
  /nix/store/x77r9ap2gf4b4gb8y0spawqafz37dzxm-python3.13-py-synologydsm-api-2.12.2-dist \
  /nix/store/1mfx2w8y9m09qkk95ndydq6s8kl2c43f-python3.14-py-synologydsm-api-2.12.2-dist \
  /nix/store/v2j5hd9fbh66idizzgmi73ly33dn39d0-python3.13-py-synologydsm-api-2.12.2 \
  /nix/store/j6zkas6bqi3rcmq1hrvdin4sh6y692m3-python3.14-py-synologydsm-api-2.12.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ax9f6vimyv7cnshn6jh34ain60f5px92-python3.13-py-synologydsm-api-2.12.2-dist \
  /nix/store/0yismkmkbligk4gdnzz0qbqsh5xs01lh-python3.14-py-synologydsm-api-2.12.2-dist \
  /nix/store/z8iw2il6kf8kyjacfmv0xii437jn8xwr-python3.14-py-synologydsm-api-2.12.2 \
  /nix/store/hflgq2d51m5fgfrn7cz4vrl54ryhxrnz-homeassistant-test-synology_dsm-2026.11.3 \
  /nix/store/xkhwjybhgg2v8va6icdw63rh2s2nvlv4-python3.13-py-synologydsm-api-2.12.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kkimigvq5s6mnx6vv2dz42h89q835750-python3.13-py-synologydsm-api-2.12.2-dist \
  /nix/store/f2dh04yfhwg5c6cn7bdg00xba9kimi3z-python3.14-py-synologydsm-api-2.12.2-dist \
  /nix/store/ifca1dfb88jpyfzaxkpafpvn3k6a5ja6-python3.13-py-synologydsm-api-2.12.2 \
  /nix/store/pa4m4922ky581vd205jfx6lbzlzcrmr1-python3.14-py-synologydsm-api-2.12.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.py-synologydsm-api
- python314Packages.py-synologydsm-api
- tests.home-assistant-components.synology_dsm

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.py-synologydsm-api
- python313Packages.py-synologydsm-api
- tests.home-assistant-components.synology_dsm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.py-synologydsm-api
- python314Packages.py-synologydsm-api
