From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kicad{,-small}: 10.0.7 -> 10.0.8
Date: Wed, 04 Nov 2026 02:26:55 +0000
Message-ID: <580809.c6620876941@nixpkgs.nixlore.dev>
In-Reply-To: <580809@nixpkgs.nixlore.dev>
References: <580809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580809#issuecomment-6620876941
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 580809`
Commit: [`cb43f1f221ebafed3c1d464022f367ad9ce94933`](https://github.com/NixOS/nixpkgs/commit/cb43f1f221ebafed3c1d464022f367ad9ce94933) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb43f1f221ebafed3c1d464022f367ad9ce94933..pull/580809/head))
Merge: [`1026debcedb8b37cae09b4bd41650a565e74b431`](https://github.com/NixOS/nixpkgs/commit/1026debcedb8b37cae09b4bd41650a565e74b431)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41719433654/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/5bbzjxwm7h9cnmh1vgc90mvp5wjwgp2y-kikit-1.8.1-dist \
  /nix/store/nzab4dfwwyvpvjxssm3488zacbdp78qr-interactive-html-bom-inti-cmnb-2.11.2-1 \
  /nix/store/fldja805y2jm2rm3cv24k18kmjz58r0h-kicad-base-10.0.8 \
  /nix/store/6irg65kanzmj0z2q3gpc42n20fjh4rvs-python3.13-padne-0.3-dist \
  /nix/store/dr6jg7xl11xg2agbfx7av8fafpykxdy2-python3.14-padne-0.3 \
  /nix/store/xj6qqjp436p18lff3x1d6g01igaf2c1q-python3.14-padne-0.3-dist \
  /nix/store/8qh6ln1s2q6yk1grdvzrwiajd349ia81-python3.14-kiauto-2.3.10-dist \
  /nix/store/mbdjyz8fv5gygmaxh3hf73jkgwxmiiby-kibot-1.9.1-dist \
  /nix/store/kz8yb8yy05lbwxwshkbsf3qfkplzvmwx-python3.13-kiauto-2.3.10-dist \
  /nix/store/npwjb5ym7x45hp7avsfrfnrf95sbjf4n-python3.14-kicadcliwrapper-1.1.1 \
  /nix/store/0yw76bfsbhiscw24zq78fzpkyfnyxvwj-python3.14-padne-0.3-dist \
  /nix/store/gladsyzmy2bg83nrzfm27j510305y3wj-kicad-testing-small-10.0-2026-11-02 \
  /nix/store/g56bpn633lrkv0kiq25prx4zps3ay23v-python3.13-kicadcliwrapper-1.1.1-dist \
  /nix/store/x7qkf4cil0vhgjxrpbcxaj189rj9280f-python3.13-kiauto-2.3.10 \
  /nix/store/1am25irniiaayqgydhfarrgm7d7pjlga-kibot-1.9.1 \
  /nix/store/f08glv8m4j3czc19dbamgkwy5ajvyh5f-kikit-1.8.1 \
  /nix/store/l2gf9xmph4fv7pj3db3ax6khqrglyar7-python3.14-kicadcliwrapper-1.1.1-dist \
  /nix/store/wk052ipbdx7zhqrflay3ln81q5r4y281-kicadaddon-kikit-1.8.1 \
  /nix/store/cynb83hfqpvzrw531lfcc5gch76wwcfi-kicad-10.0.8 \
  /nix/store/pwk4spqf7nq71al4w2bp2bzqy5i3xdjm-kicad-base-10.0.8 \
  /nix/store/mp85ckb38dmp84py9vvb5rqlmh81ha3j-python3.13-kicadcliwrapper-1.1.1 \
  /nix/store/z4b3wlfqpr77y2jj14rv1nnylvslzgix-python3.14-kiauto-2.3.10 \
  /nix/store/9mvipfcjyxwxkwx86i55dxa1kxpd5r2s-python3.14-padne-0.3 \
  /nix/store/a58k65caarvn4z7b7ib4pqhs1gw4jqwr-kicad-small-10.0.8 \
  /nix/store/qkxiag0phg6ibxnin9f1ihqzihwd224j-python3.13-padne-0.3 \
  /nix/store/1cgcxn3q976iszvr4axa2wrkx3cdha5v-kicadaddon-kikit-library-1.8.1 \
  /nix/store/hp7kvnn9jaiqvpv0yg5dpvh8r83x82bv-kicad-testing-10.0-2026-11-02
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- interactive-html-bom
- kicad-unstable
- kicad-unstable-small

  :white_check_mark: 18 packages built:

- interactive-html-bom-inti-cmnb
- kicad
- kicad-testing
- kicad-testing-small
- kibot
- kicad-small
- kicadAddons.kikit
- kikit
- kicadAddons.kikit-library
- python313Packages.kicad
- python313Packages.kiauto
- python313Packages.kicadcliwrapper
- python314Packages.kiauto
- python314Packages.kicad
- python314Packages.kicadcliwrapper
- python314Packages.padne
- padne
- python313Packages.padne
