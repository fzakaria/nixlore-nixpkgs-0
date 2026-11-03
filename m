From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.koji: 1.36.0 -> 1.36.1
Date: Tue, 03 Nov 2026 04:01:17 +0000
Message-ID: <582497.c6595111795@nixpkgs.nixlore.dev>
In-Reply-To: <582497@nixpkgs.nixlore.dev>
References: <582497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582497#issuecomment-6595111795
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582497`
Commit: [`44a6e857f5a14a480a6ab5394b3fb698fd693b4b`](https://github.com/NixOS/nixpkgs/commit/44a6e857f5a14a480a6ab5394b3fb698fd693b4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44a6e857f5a14a480a6ab5394b3fb698fd693b4b..pull/582497/head))
Merge: [`3a4b707d269a3f34620b8f57977fdc5f45d14494`](https://github.com/NixOS/nixpkgs/commit/3a4b707d269a3f34620b8f57977fdc5f45d14494)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41575100615/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xi5ycyd8cjqif5x44xvy3gvq5634bdjv-python3.13-rpkg-1.69 \
  /nix/store/jlgvx2kwiy0krrk3mvm6vmcq5kcdiyp1-python3.14-bodhi-client-26.4.0-dist \
  /nix/store/psiyqd8pbqbsab0sqf8mc159ihdpb7i3-fedpkg-1.47-dist \
  /nix/store/m5jmjccwyzwi6h09j536msz2z6rlb3bc-python3.14-koji-1.36.1 \
  /nix/store/4ryah4kffcdyll5a0dnljhk87yxg2bpx-python3.13-rpkg-1.69-dist \
  /nix/store/w347j2f32g0i01si4jqfi706hwrrw6dq-python3.14-bodhi-client-26.4.0 \
  /nix/store/5aay9y4mifh0k08cpsrwwwqpyvmq8z00-python3.13-koji-1.36.1 \
  /nix/store/qvgyghjx1isj15irckjxxwd0r4jw43gl-python3.13-koji-1.36.1-dist \
  /nix/store/ljf4gqy3nbmfr32n7p3znx7i4mskbxsp-python3.14-koji-1.36.1-dist \
  /nix/store/vsv3h624a4kjfrwpxc078fp5ln6lsijm-python3.13-bodhi-client-26.4.0 \
  /nix/store/i2l2w100n27i1k4nljpjh6rl58cadp5v-python3.13-bodhi-client-26.4.0-dist \
  /nix/store/n7ybp85nzy5zxnfmmli4q5s4ww70lacf-python3.14-rpkg-1.69-dist \
  /nix/store/a31m1p90pnkzya1xbw1r8lp0kdh75jnb-python3.14-rpkg-1.69 \
  /nix/store/vsn5n2b9ffjw4fsbdxznrdkj0nvm0br8-fedpkg-1.47
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qgsywfydx1n7kxvd1y8vig8lz58pnic3-python3.13-rpkg-1.69 \
  /nix/store/qv2vlbjg27h15an88p8px3w3nszr2m46-python3.14-koji-1.36.1 \
  /nix/store/xywrrrjd8gl95syp9n15p00nqcl7jyd1-python3.13-bodhi-client-26.4.0 \
  /nix/store/q84i7jv19mfp2n38crabpkrwvx8c3h83-python3.13-rpkg-1.69-dist \
  /nix/store/4rpbd52g6s4vyyc51azy2z165flpmf5r-fedpkg-1.47-dist \
  /nix/store/jd821n7h1yh41b1gla39vgnl7sylmi6n-python3.13-koji-1.36.1-dist \
  /nix/store/bkydz6na72amnxkqi8xnals6317fg837-python3.14-bodhi-client-26.4.0-dist \
  /nix/store/04ybf1d4i0gj3kcrlw5ky4z5s74q5dkh-python3.14-rpkg-1.69-dist \
  /nix/store/pdsqhgks3drk6zh3h0q74i6dfn97jdzq-python3.13-koji-1.36.1 \
  /nix/store/2j76pvx24bcrjlcmvgj84xw7v4lmz54f-python3.13-bodhi-client-26.4.0-dist \
  /nix/store/b53nxxf2c1d4zzlxfl8bhl0h2ds5wd2p-python3.14-rpkg-1.69 \
  /nix/store/882vsdjm0j016dlr2xxw3hlkyjrm7x8f-python3.14-koji-1.36.1-dist \
  /nix/store/iffmk3bgaa6xwaj5gi854qslyriinl3n-python3.14-bodhi-client-26.4.0 \
  /nix/store/srnfmbp56z1npyn81ngxgary75dpp76z-fedpkg-1.47
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k1q88rhx5cyrd03v174bxqm5kf1rjgld-python3.13-rpkg-1.69-dist \
  /nix/store/ff74gdhd782n9046xbgdijphb4d0vvb4-python3.14-bodhi-client-26.4.0 \
  /nix/store/mb5zyncpkbhcfmca78gjlxfnc2f85ij7-fedpkg-1.47 \
  /nix/store/7dhbwmdli32jfl3p85mk70li46yvykqc-python3.13-koji-1.36.1 \
  /nix/store/7a071hsvaaglc5w0cy25c2cbky6z9s5d-python3.13-rpkg-1.69 \
  /nix/store/yg80jjhi0r27szznxnl1ihrmi2id8q0w-python3.14-rpkg-1.69-dist \
  /nix/store/mvpnsyvmzlj6dpb48any0h48093sc964-python3.14-bodhi-client-26.4.0-dist \
  /nix/store/5a73a7svjpf89773adlyhrykzqg7w4i2-fedpkg-1.47-dist \
  /nix/store/znzrjjfiahgd8s8k5z0dyzwcpfrpbdil-python3.14-koji-1.36.1-dist \
  /nix/store/39l45j0niqswmwsggi77cv4212sldzl6-python3.13-koji-1.36.1-dist \
  /nix/store/k4774yryczfvzcv94d14rl6jy057gm84-python3.14-koji-1.36.1 \
  /nix/store/0ki8spwirb9mzmx8c2v4y7hr80kpr6wl-python3.13-bodhi-client-26.4.0-dist \
  /nix/store/6afkd71wyr4rsp6692apla88zfyq5wp2-python3.14-rpkg-1.69 \
  /nix/store/r0jfxzv5b2x374mrkxy25n5bkf50b2yb-python3.13-bodhi-client-26.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.koji
- python313Packages.rpkg
- python314Packages.bodhi-client
- python314Packages.koji
- python313Packages.bodhi-client
- python314Packages.rpkg
- fedpkg

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.koji
- python313Packages.rpkg
- python314Packages.bodhi-client
- python314Packages.koji
- python314Packages.rpkg
- fedpkg
- python313Packages.bodhi-client

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- fedpkg
- python313Packages.bodhi-client
- python313Packages.koji
- python313Packages.rpkg
- python314Packages.bodhi-client
- python314Packages.koji
- python314Packages.rpkg
