From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dvclive: 3.49.0 -> 3.49.1
Date: Sat, 31 Oct 2026 02:52:25 +0000
Message-ID: <530467.c6538046298@nixpkgs.nixlore.dev>
In-Reply-To: <530467@nixpkgs.nixlore.dev>
References: <530467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530467#issuecomment-6538046298
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 530467 --eval local`
Commit: [`940db1428f575982a76aa50948de4f640826e349`](https://github.com/NixOS/nixpkgs/commit/940db1428f575982a76aa50948de4f640826e349) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/940db1428f575982a76aa50948de4f640826e349..pull/530467/head))
Merge: [`3517fd15104a6732bec0a19d21e522d7825d4d27`](https://github.com/NixOS/nixpkgs/commit/3517fd15104a6732bec0a19d21e522d7825d4d27)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41155090379/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s73kjiymjk050j5jjhxni2n947da7msz-python3.13-dvclive-3.49.1-dist \
  /nix/store/8zzkyfmv3bi9im4igaz37hw92lk93mxj-python3.14-dvclive-3.49.1-dist \
  /nix/store/ffsv29pvkiya0smbld6009i93crmi5bc-python3.14-dvclive-3.49.1 \
  /nix/store/xx755ggip44wqbxm5g8r1bkzfqzwdbc3-python3.13-mmengine-0.10.7 \
  /nix/store/snrq1584808gqxjbbflb73azkfy28z88-python3.14-mmengine-0.10.7 \
  /nix/store/5bgsgqswgprpvnppjqgi2753sd6isz8g-python3.14-mmengine-0.10.7-dist \
  /nix/store/7s6ijn82gkw2dh7fjqqjxn2fnhh93n37-python3.13-dvclive-3.49.1 \
  /nix/store/rvdsdgfl6v4c1mn89mxim2zibchb6lym-python3.13-mmengine-0.10.7-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w3psivznyrrybmbbmj520vwj72jfsfi5-python3.13-mmengine-0.10.7 \
  /nix/store/whrl7b1j3pdr0zx5dha1w344c443sdny-python3.14-mmengine-0.10.7-dist \
  /nix/store/vnkgs9217r4z73yjyb43i168ym9vqv2c-python3.14-dvclive-3.49.1 \
  /nix/store/9qv0n91q8jqi0g8l37n8p3x7j58f83w8-python3.13-mmengine-0.10.7-dist \
  /nix/store/6v05vwi6xylandw28zb6qlf1sm921vc4-python3.13-dvclive-3.49.1-dist \
  /nix/store/fy6p4qk8q6mg8qp5r33pp8j09v04yh3d-python3.14-mmengine-0.10.7 \
  /nix/store/bkbbmknaa5ap9xcljp4vfkavdfi34jcy-python3.13-dvclive-3.49.1 \
  /nix/store/b7w3whjvsbhj1x21i0810npyxknamali-python3.14-dvclive-3.49.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/byf4jbn4fq1mv0wibimiamsrh5dspmpa-python3.14-mmengine-0.10.7-dist \
  /nix/store/8aswnfb7275izzr2mkaq2j21ybryfz2h-python3.13-mmengine-0.10.7-dist \
  /nix/store/9yzjc6z5nf1ybc608zxncwdad6zsb468-python3.13-mmengine-0.10.7 \
  /nix/store/vl9dxgskcnhqd63i3zyr0sd6mzx66rw2-python3.14-dvclive-3.49.1 \
  /nix/store/9cch68gkps7my1kyz2f53q4pawbs94sm-python3.13-dvclive-3.49.1 \
  /nix/store/gjijdrx3scwdg7vm62iijmyim6n8bbmy-python3.14-dvclive-3.49.1-dist \
  /nix/store/1nmr4fw96ng4j9d2rkg2rfzhwwilfwsl-python3.13-dvclive-3.49.1-dist \
  /nix/store/6jagnjvad4rnn8wk1nqsw0di71ixwh97-python3.14-mmengine-0.10.7
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.mmcv
- python314Packages.mmcv

  :white_check_mark: 4 packages built:

- python313Packages.dvclive
- python314Packages.dvclive
- python313Packages.mmengine
- python314Packages.mmengine

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.mmcv
- python314Packages.mmcv

  :white_check_mark: 4 packages built:

- python313Packages.dvclive
- python314Packages.dvclive
- python313Packages.mmengine
- python314Packages.mmengine

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.mmcv
- python314Packages.mmcv

  :white_check_mark: 4 packages built:

- python313Packages.dvclive
- python313Packages.mmengine
- python314Packages.dvclive
- python314Packages.mmengine
