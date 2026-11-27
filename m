From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozcdic-ut-personal-names: 0-unstable-2026-10-02 -> 0-unstable-2026-11-03
Date: Fri, 27 Nov 2026 04:39:18 +0000
Message-ID: <593951.c7209984375@nixpkgs.nixlore.dev>
In-Reply-To: <593951@nixpkgs.nixlore.dev>
References: <593951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593951#issuecomment-7209984375
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593951`
Commit: [`b0966ea7c142b618389661cad2b3dc512ac0c773`](https://github.com/NixOS/nixpkgs/commit/b0966ea7c142b618389661cad2b3dc512ac0c773) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0966ea7c142b618389661cad2b3dc512ac0c773..pull/593951/head))
Merge: [`e129299829eb62d698aed36c791e4e0772ee0cfa`](https://github.com/NixOS/nixpkgs/commit/e129299829eb62d698aed36c791e4e0772ee0cfa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45935072203/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lwy9lvqw558b3cdak720jq96ankczmjg-mozcdic-ut-personal-names-0-unstable-2026-11-03 \
  /nix/store/wp5q6n6jq49gb2vca7gnkxnqw8bysgvn-ibus-mozc-3.35.6354 \
  /nix/store/rij7vxpjcfwbirfj7x4wdjrhvhlh2jl1-fcitx5-mozc-3.35.6354 \
  /nix/store/lqg7jvlxq7wmkl6w6byh07l1v75j6jfw-mozc-server-3.35.6354
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q56jp4vvvi7ri5852vhlfkwh7k0dfn10-mozcdic-ut-personal-names-0-unstable-2026-11-03 \
  /nix/store/mwvyc231y99bsnpi010mgb8mkrfxmis9-mozc-server-3.35.6354 \
  /nix/store/kgaziz2bvlpkf30amdicf3sz98p911fd-ibus-mozc-3.35.6354 \
  /nix/store/499dyyqi0nz2jc1lpkpgy4mn8kg1s4xw-fcitx5-mozc-3.35.6354
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pjgnjypf3z2bbb031cspl1z7wii63pbq-mozcdic-ut-personal-names-0-unstable-2026-11-03
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- mozc-ut
- mozcdic-ut-personal-names
- ibus-engines.mozc-ut
- fcitx5-mozc-ut

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- mozc-ut
- mozcdic-ut-personal-names
- ibus-engines.mozc-ut
- fcitx5-mozc-ut

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mozcdic-ut-personal-names
