From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydriller: 2.9 -> 2.10
Date: Thu, 02 Jul 2026 06:11:58 +0000
Message-ID: <537688.c4862729662@nixpkgs.nixlore.dev>
In-Reply-To: <537688@nixpkgs.nixlore.dev>
References: <537688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537688#issuecomment-4862729662
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537688`
Commit: [`9fb85a540087ba300de563e364d851431a0f6af6`](https://github.com/NixOS/nixpkgs/commit/9fb85a540087ba300de563e364d851431a0f6af6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9fb85a540087ba300de563e364d851431a0f6af6..pull/537688/head))
Merge: [`66da080c2a6364fdc50b58ef00c7c26a7cc5b531`](https://github.com/NixOS/nixpkgs/commit/66da080c2a6364fdc50b58ef00c7c26a7cc5b531)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28569198640/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/chy743mcwjy3qhsg89zbg5m567xli880-python3.13-netbox-config-backup-2.2.2 \
  /nix/store/npnvsfzjppmpzaw7vaj7bnpcscaszia0-python3.14-pydriller-2.10-dist \
  /nix/store/7zykgsk8zxgdh5sf2a00h2qyd1xvz4bf-python3.13-netbox-config-backup-2.2.2-dist \
  /nix/store/iqn65jb74v9wjbkcbqi3xza2bxfnjjkp-python3.13-pydriller-2.10-dist \
  /nix/store/qp718h00w4qdhj8lfw9f4n265a5cfa0g-python3.14-pydriller-2.10 \
  /nix/store/b5f4ky7w899m20jr55i5kyfbsdzm1x61-python3.13-pydriller-2.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xygxb8ans8q8a3ixnmg0x586fgxrgscx-python3.13-pydriller-2.10-dist \
  /nix/store/1whnifj4xm5m8ahcp1pi6axhjdisi35r-python3.13-pydriller-2.10 \
  /nix/store/5zrh12h59gb2r2y8rcmq85j928pqy9nk-python3.14-pydriller-2.10 \
  /nix/store/rxcznxz73cwv91wr343flrc4zl33vzcl-python3.13-netbox-config-backup-2.2.2 \
  /nix/store/x3l2ndadq66ggm3yldizkzw2d4js72sl-python3.14-pydriller-2.10-dist \
  /nix/store/51xz1hwj4lcykdydw9s8jm0mscykwfyl-python3.13-netbox-config-backup-2.2.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/mmj30ngs5g90crcai1wnvsqs6805djkz-python3.14-pydriller-2.10 \
  /nix/store/hnb1i26n5wnkw1ca9r8s5gw90sn6d57j-python3.14-pydriller-2.10-dist \
  /nix/store/nilwrkd57zasw9872givdnwxjibjc816-python3.13-pydriller-2.10-dist \
  /nix/store/vrqn03nbq8i6ddlr4dgd21ang3l079qp-python3.13-pydriller-2.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fc6jvzlicvr85r60w6hn9gbhjml3v5ai-python3.14-pydriller-2.10 \
  /nix/store/3kdznpjxg42b3lgk6kbm8nw9mxcv3rqq-python3.13-pydriller-2.10 \
  /nix/store/rsvk4clwcmgsrhn51xrpdxd67bvbc6il-python3.13-pydriller-2.10-dist \
  /nix/store/aqycirdjxsfcflncjrl53yc2xckgpp1z-python3.14-pydriller-2.10-dist
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- netboxPlugins.netbox-config-backup
- python313Packages.pydriller
- python314Packages.pydriller

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- netboxPlugins.netbox-config-backup
- python313Packages.pydriller
- python314Packages.pydriller

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.pydriller
- python314Packages.pydriller

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.pydriller
- python314Packages.pydriller
