From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-postgresqlflexibleservers: 3.0.0b1 -> 3.0.0
Date: Sat, 07 Nov 2026 13:13:51 +0000
Message-ID: <498561.c6707405362@nixpkgs.nixlore.dev>
In-Reply-To: <498561@nixpkgs.nixlore.dev>
References: <498561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498561#issuecomment-6707405362
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 498561`
Commit: [`6983cadc268e4b623ce98bcbbf8f8b968b6c0e53`](https://github.com/NixOS/nixpkgs/commit/6983cadc268e4b623ce98bcbbf8f8b968b6c0e53) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6983cadc268e4b623ce98bcbbf8f8b968b6c0e53..pull/498561/head))
Merge: [`f2378f8b3e745a4ccb286ded6ddd59331d64ad6f`](https://github.com/NixOS/nixpkgs/commit/f2378f8b3e745a4ccb286ded6ddd59331d64ad6f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42371816278/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mq61q6hj0a8v579v1fzbayfyh29h1w9p-python3.13-azure-mgmt-postgresqlflexibleservers-3.0.0 \
  /nix/store/37nlnjwj2k5kdbjk1h13x8rc58dkk4cf-vscode-extension-ms-azuretools-vscode-bicep-0.48.1 \
  /nix/store/bh2bh6w6a5ydfa4mcqqa1am9vdbqzh6n-python3.14-azure-cli-2.91.0-dist \
  /nix/store/q72njjvs7ngicg8iss59z8s2zb61hjym-python3.14-azure-cli-2.91.0 \
  /nix/store/ply3bphz8g281y7gif61k9cic5vdywwv-python3.14-azure-mgmt-postgresqlflexibleservers-3.0.0-dist \
  /nix/store/r066vmi5rlkad85wgm530nqcd8jcv6s2-prowler-5.47.0 \
  /nix/store/5da1ar7krqkr6nvhbhwfhnrq64ssvjxg-python3.14-azure-mgmt-postgresqlflexibleservers-3.0.0 \
  /nix/store/7hxzikbqykj6vi3ha8dzii7lpwccivv8-azure-mcp-3.0.0-beta.33 \
  /nix/store/sv6w4qn457bn8lcggpaj6vawig1yph9n-aks-mcp-server-0.0.20 \
  /nix/store/51fchnxzi4mlwzmmlwq6hlrmvrfqqrzb-prowler-5.47.0-dist \
  /nix/store/fljgrflx4wm1mafh1wg3a4qnbfa84q5f-python3.13-azure-mgmt-postgresqlflexibleservers-3.0.0-dist \
  /nix/store/hmv34xz8qhmvjca4xi53gwzpg8myw6az-azurefox-1.5.0 \
  /nix/store/571lxr9092j3cwpplmxrci6rr4vqdg68-azurefox-1.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hpgnkghsifl10764yv0s7z84pl7572x2-prowler-5.47.0 \
  /nix/store/nzfsap72nlf0ymdixck17fscp7j9i3nd-prowler-5.47.0-dist \
  /nix/store/sgiy0xbw0kmh126jpnyq8n4fvspl5zxv-python3.13-azure-mgmt-postgresqlflexibleservers-3.0.0-dist \
  /nix/store/jws5179n761l2dzlfxvjkg71hdakjmi2-azure-mcp-3.0.0-beta.33 \
  /nix/store/ri4nsf0ma219k3wf842a1c54yif5530c-azurefox-1.5.0 \
  /nix/store/aipfdjsmka457az04621nw0m4garj04x-aks-mcp-server-0.0.20 \
  /nix/store/1rbiir3nxc93ais0d1f6gq3hajalxm7f-python3.13-azure-mgmt-postgresqlflexibleservers-3.0.0 \
  /nix/store/zal5sb64sagp1kf0r4r3lnsmyxfari2x-python3.14-azure-mgmt-postgresqlflexibleservers-3.0.0-dist \
  /nix/store/xi27x55mxi560ihylxk2hly0igqifc6m-python3.14-azure-cli-2.91.0-dist \
  /nix/store/r9z1bar2b3a5w4j10wzw7a9rf2dc93ic-azurefox-1.5.0-dist \
  /nix/store/ssg077sm2f2wxndzlzm7kv3c4mkixf00-python3.14-azure-mgmt-postgresqlflexibleservers-3.0.0 \
  /nix/store/kjlwja1b3lpfdmdy3ml0n4d7r1v2vk8i-python3.14-azure-cli-2.91.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1sa6avqxhgp2gyp5g8v3bxbb7lv1szb5-python3.14-azure-mgmt-postgresqlflexibleservers-3.0.0 \
  /nix/store/zr2h81f8s0zk1y1gvymn72i72il3698d-python3.13-azure-mgmt-postgresqlflexibleservers-3.0.0-dist \
  /nix/store/f0jbfzv2s3sxp6vgdz52kxyla363nsf3-python3.14-azure-mgmt-postgresqlflexibleservers-3.0.0-dist \
  /nix/store/6bd9jpf4rj2isbbcdvp0phahfd1wj6hh-python3.13-azure-mgmt-postgresqlflexibleservers-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- azure-cli
- azure-mcp
- aks-mcp-server
- azurefox
- python314Packages.azure-mgmt-postgresqlflexibleservers
- python313Packages.azure-mgmt-postgresqlflexibleservers
- vscode-extensions.ms-azuretools.vscode-bicep
- prowler

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- azure-cli
- aks-mcp-server
- azure-mcp
- azurefox
- python314Packages.azure-mgmt-postgresqlflexibleservers
- python313Packages.azure-mgmt-postgresqlflexibleservers
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- aks-mcp-server
- azure-cli
- azure-mcp
- azurefox
- prowler
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python313Packages.azure-mgmt-postgresqlflexibleservers
- python314Packages.azure-mgmt-postgresqlflexibleservers
