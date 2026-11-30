From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mautrix: 0.21.1 -> 0.21.2
Date: Mon, 30 Nov 2026 09:02:27 +0000
Message-ID: <595421.c7273661125@nixpkgs.nixlore.dev>
In-Reply-To: <595421@nixpkgs.nixlore.dev>
References: <595421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595421#issuecomment-7273661125
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595421`
Commit: [`cd0ebea4440f3d9c3eb0c289ab321db278368fd4`](https://github.com/NixOS/nixpkgs/commit/cd0ebea4440f3d9c3eb0c289ab321db278368fd4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd0ebea4440f3d9c3eb0c289ab321db278368fd4..pull/595421/head))
Merge: [`af0df5606ab39e87f47cc21977119ae14b23336f`](https://github.com/NixOS/nixpkgs/commit/af0df5606ab39e87f47cc21977119ae14b23336f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46384913922/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h05d1k1zk9s4544s84648cpp7k852y7m-mautrix-telegram-0.15.3 \
  /nix/store/1anyr1bhciy8nayb19liznn5knqf1clh-mautrix-googlechat-0.5.2 \
  /nix/store/ap9sjmrhwpz682dxv9wyvprdm8csaxya-python3.13-mautrix-0.21.2-dist \
  /nix/store/dr71ancfg0h9205bnns2xxgbfs5gwwvs-python3.13-mautrix-0.21.2 \
  /nix/store/jzm9yz7src1bvj0alk9065ysbw7xwmxl-python3.14-mautrix-0.21.2-dist \
  /nix/store/251ajq11rz2gm7sq4417x8psvvhgrzca-MatrixZulipBridge-0.4.1 \
  /nix/store/xkxrhzdnin3v36pgkz2p0ppr8rw0l8q0-maubot-0.6.0 \
  /nix/store/962wj5r8n872bd7wwi7chnr174q7q75z-maubot-0.6.0-dist \
  /nix/store/rvsgdsy6gjdr4bnmz2s7qc53liwpvbln-heisenbridge-1.15.4 \
  /nix/store/n47zkkrb0wwbdw3gp2g3qdp7h4kwfrv0-mautrix-telegram-0.15.3-dist \
  /nix/store/jcsbyfra6wi27hvgshpci9dkx4a0dm66-MatrixZulipBridge-0.4.1-dist \
  /nix/store/a36164k33syxdm59lm3nx576bzxzcznc-mautrix-googlechat-0.5.2-dist \
  /nix/store/yj9ipbb1yiq2mzvdwbcxs2f41kcpnadj-heisenbridge-1.15.4-dist \
  /nix/store/dn5rayybchk4x071mm8mz6xwxhpf9083-python3.14-mautrix-0.21.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/swf59z0z839j8q4z3lhvw28hk5a6q3b9-python3.13-mautrix-0.21.2-dist \
  /nix/store/9xsvflmrjdpz7gqvv3yb7rkigcqfm7hz-mautrix-googlechat-0.5.2 \
  /nix/store/ii93ynzc9xa5ipjj34vjdifb6wwfb9r1-mautrix-telegram-0.15.3-dist \
  /nix/store/3w94np2jpngcds83l7bj1ic9h4mai9k9-heisenbridge-1.15.4 \
  /nix/store/dbq12fmd7f89ci4dm77f75hdbsy2agyb-MatrixZulipBridge-0.4.1 \
  /nix/store/g9746i5j78xcz7f162gyk049iqkwa6dg-python3.13-mautrix-0.21.2 \
  /nix/store/x5rn6larr1kvhyjmikh495paw1sp39xj-mautrix-telegram-0.15.3 \
  /nix/store/p7b016bvwh5dl87w1g1rsw6x2jpm6im8-maubot-0.6.0-dist \
  /nix/store/s59i3rsbx9sanlj7jwf6c2bq4adf6jzp-mautrix-googlechat-0.5.2-dist \
  /nix/store/z5icfhp35x9gfb1crhinzi94a51n1ppv-MatrixZulipBridge-0.4.1-dist \
  /nix/store/4q2rb541r0a7y829y40wyssydaslg93v-heisenbridge-1.15.4-dist \
  /nix/store/sf7xm5838fv8q7rvv8hi2rv07a37ri2l-python3.14-mautrix-0.21.2-dist \
  /nix/store/ab1nxg2r36815l8yx8ywjzd961a58vba-maubot-0.6.0 \
  /nix/store/wsnahs0w7n4h21dxxlkp0ky8mqdg8hi1-python3.14-mautrix-0.21.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i6gqm77br0qb6mg9p7pi92hmkbvlz1lx-maubot-0.6.0-dist \
  /nix/store/4d4gf3570j2dpamxvmkw7yxxqs5klzg5-python3.13-mautrix-0.21.2 \
  /nix/store/izxky9yysagj82hk4rna43kbd36wrqq2-MatrixZulipBridge-0.4.1 \
  /nix/store/4zhha41fpa2w3jzfjk09ipl79hqh9wkc-MatrixZulipBridge-0.4.1-dist \
  /nix/store/v64q9wzx7fmxixyjywldrf3b4nw9npsw-python3.14-mautrix-0.21.2 \
  /nix/store/jawgg6wkjf0qf1j4sgmn30ji5apxmw9r-python3.13-mautrix-0.21.2-dist \
  /nix/store/5byl4vphfdb0mrhsk3rm1qrxcw19xwi8-heisenbridge-1.15.4 \
  /nix/store/8dskpjs4axikw8kpd41k9c3dgz7yvgj0-python3.14-mautrix-0.21.2-dist \
  /nix/store/1nhxmzh4icgw34pmddw7v5yngnfmrvsg-heisenbridge-1.15.4-dist \
  /nix/store/smxy0ga0w1wzqz43v56ndzbzxcnwd6d0-maubot-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- heisenbridge
- maubot
- mautrix-googlechat
- mautrix-telegram
- matrix-zulip-bridge
- python314Packages.mautrix (python314Packages.mautrix-appservice)
- python313Packages.mautrix (python313Packages.mautrix-appservice)

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- heisenbridge
- mautrix-googlechat
- maubot
- matrix-zulip-bridge
- mautrix-telegram
- python314Packages.mautrix (python314Packages.mautrix-appservice)
- python313Packages.mautrix (python313Packages.mautrix-appservice)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- heisenbridge
- matrix-zulip-bridge
- maubot
- python313Packages.mautrix (python313Packages.mautrix-appservice)
- python314Packages.mautrix (python314Packages.mautrix-appservice)
