From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ohme: 1.9.2 -> 1.9.3
Date: Thu, 26 Nov 2026 02:33:25 +0000
Message-ID: <593094.c7180911938@nixpkgs.nixlore.dev>
In-Reply-To: <593094@nixpkgs.nixlore.dev>
References: <593094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593094#issuecomment-7180911938
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593094`
Commit: [`ec70f3823fb535ee3837d88d5d6f483a4bad789b`](https://github.com/NixOS/nixpkgs/commit/ec70f3823fb535ee3837d88d5d6f483a4bad789b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec70f3823fb535ee3837d88d5d6f483a4bad789b..pull/593094/head))
Merge: [`e8548557e7860ec57c50698c172b6d319612c85f`](https://github.com/NixOS/nixpkgs/commit/e8548557e7860ec57c50698c172b6d319612c85f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45742497388/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0v8z39sf5s3iyw7lzgjlhkyqimvylk6i-python3.14-ohme-1.9.3 \
  /nix/store/cg7gjvw1x3l3jgqggpbbr8l6jgy2s7sr-python3.13-ohme-1.9.3 \
  /nix/store/jzh10bfs3cb7fxsdhb3manhfzy7gy13b-homeassistant-test-ohme-2026.11.3 \
  /nix/store/a5y0l9ihs43mdxiiva87l3c5py13c22l-python3.14-ohme-1.9.3-dist \
  /nix/store/8197ir2pbv6lff48y640adzgc184r8ka-python3.13-ohme-1.9.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/71hyizginf2hazh6zrmd2wbnjyc53j0c-python3.13-ohme-1.9.3-dist \
  /nix/store/bahl58w8gdq9fhypyj3zk4zhm3fk37pz-python3.14-ohme-1.9.3 \
  /nix/store/alrfr4q6pma92csf20pzpv44325f26cg-python3.13-ohme-1.9.3 \
  /nix/store/xbnc8llfzy93b5xa89i8szz79xl7jhan-homeassistant-test-ohme-2026.11.3 \
  /nix/store/mhibv771dn5svjic6gjhjqqy01fffsxf-python3.14-ohme-1.9.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6kgbrcvsdp7xnv8h96khls61r5947ng7-python3.14-ohme-1.9.3 \
  /nix/store/x5jai3yqilih326gall2pfin70wpgdhi-python3.14-ohme-1.9.3-dist \
  /nix/store/jid4zi182j84ipvhn58gb8mfldh1jzx1-python3.13-ohme-1.9.3-dist \
  /nix/store/aiisy84q05db24awkk5c8ypmsbxhwhs7-python3.13-ohme-1.9.3
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.ohme
- python314Packages.ohme
- tests.home-assistant-components.ohme

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.ohme
- python314Packages.ohme
- tests.home-assistant-components.ohme

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.ohme
- python314Packages.ohme
