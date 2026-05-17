From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbig2enc: 0.30 -> 0.31
Date: Sun, 17 May 2026 12:49:30 +0000
Message-ID: <521234.c4470716798@nixpkgs.nixlore.dev>
In-Reply-To: <521234@nixpkgs.nixlore.dev>
References: <521234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521234#issuecomment-4470716798
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521234`
Commit: [`d762203398bc94197afbb5da0007282e104dc8c6`](https://github.com/NixOS/nixpkgs/commit/d762203398bc94197afbb5da0007282e104dc8c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d762203398bc94197afbb5da0007282e104dc8c6..pull/521234/head))
Merge: [`96d54f352474e890a1c414ad4708a7f567543f67`](https://github.com/NixOS/nixpkgs/commit/96d54f352474e890a1c414ad4708a7f567543f67)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25990398660

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521234-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4j0ya0r74lw12dsq89gprylx2lgwglm7-jbig2enc-0.31 \
  /nix/store/dqxj6zbgyjrnxfp7qbiifdcd4av30l4h-python3.13-ocrmypdf-17.4.2 \
  /nix/store/386b45rxw1c9cykizmsf6m6zfk3ganmb-python3.13-ocrmypdf-17.4.2-dist \
  /nix/store/ap9h5lp1c4xr68dvj6s0f293vwxqgn40-paperless-ngx-2.20.15 \
  /nix/store/024ymn6hllr23pds0qg954b2vyx6hjx7-paperless-ngx-2.20.15-dist \
  /nix/store/lbwwz9mnpabvfzkjxvgzdx3jn11k51vl-python3.13-ocrmypdf-16.13.0 \
  /nix/store/pbpwwalhlvcr6hkxhlg90gvcp270cp3p-python3.13-ocrmypdf-16.13.0-dist \
  /nix/store/4irjfmqlzzzy590871ylfc9fyk3rhh6g-python3.14-ocrmypdf-17.4.2 \
  /nix/store/3hbzm0921904ggi64lnrkxhdcvbg648d-python3.14-ocrmypdf-17.4.2-dist \
  /nix/store/hnybszcm7y9mdh84yw3dlwas3c5ld84m-python3.14-ocrmypdf-16.13.0 \
  /nix/store/sdy3c6613cqxxnbivg0cv467kf22wlh9-python3.14-ocrmypdf-16.13.0-dist \
  /nix/store/40wazkbxgglbys33z14dwfhzrppallhp-scantpaper-3.0.7 \
  /nix/store/95ay4ri3n2xvng51yylzw8n07361j0hh-scantpaper-3.0.7-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521234-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/jy7sqn4v61nnjfg62l4bfqrg04kbymfd-jbig2enc-0.31 \
  /nix/store/nzy74hrmz9a036kc9xvwz6b2w4afrays-python3.13-ocrmypdf-17.4.2 \
  /nix/store/97ny1r025s7wcwm9rlk79cdw1yg3axi8-python3.13-ocrmypdf-17.4.2-dist \
  /nix/store/yyr7vvzdrmckw5wcxhkr862i6n408gda-paperless-ngx-2.20.15 \
  /nix/store/jhcw5vnb44gsfb7wffyn5vigfwz2gjqk-paperless-ngx-2.20.15-dist \
  /nix/store/w260cnhpclxqqw2gwxa428k32wg8d94v-python3.13-ocrmypdf-16.13.0 \
  /nix/store/dn9clminz5w7rxdp46b9gjajy1gqwdl6-python3.13-ocrmypdf-16.13.0-dist \
  /nix/store/1ppxzrf32cy7pgswjxv02s3lsyxjadq9-python3.14-ocrmypdf-17.4.2 \
  /nix/store/9ll79dmvxg2w446vrjk9dw22q9b169wh-python3.14-ocrmypdf-17.4.2-dist \
  /nix/store/r7d0wfcqndabyj5l1wdbmwb35wwrfsyy-python3.14-ocrmypdf-16.13.0 \
  /nix/store/v1d995fpd96x1j91xcng24mfpzqsq5v1-python3.14-ocrmypdf-16.13.0-dist \
  /nix/store/hb79vpn6gidycn0qxaym0irzwg4fxgcr-scantpaper-3.0.7 \
  /nix/store/lpn32370q8qwwf9g1m00knvbwlkvli89-scantpaper-3.0.7-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521234-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/j62lmqvi823bsif30gpi174vf4cgmlpq-jbig2enc-0.31 \
  /nix/store/7b243bqjybvdbzlz4jmk30zl40ypwdfi-python3.13-ocrmypdf-17.4.2 \
  /nix/store/rcn6kbszrrgvv9prawcij8y21ffqy7la-python3.13-ocrmypdf-17.4.2-dist \
  /nix/store/88ddfxx5xxhj7djvzcc3flr79lllm5mq-paperless-ngx-2.20.15 \
  /nix/store/rc7x2n1jqln7cj14nywwqy2kiyv9jjh4-paperless-ngx-2.20.15-dist \
  /nix/store/1pn7v1pjx8pjrv82qg5d1jl838dp269w-python3.13-ocrmypdf-16.13.0 \
  /nix/store/6r5czzm8x4zjvp0pd93f2sz7s3jw01hj-python3.13-ocrmypdf-16.13.0-dist \
  /nix/store/g2pp67x0i63bg79n26f79s2vacbr0axn-python3.14-ocrmypdf-16.13.0 \
  /nix/store/c9ds147m87kqilp3gs0yxqihsqzni9ib-python3.14-ocrmypdf-16.13.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521234-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/7mfyypd30vdc46n3rmdyv8axsnz4q3r3-jbig2enc-0.31 \
  /nix/store/x3qgffp4swkh20g1kc6y3m5bd14hbbg8-python3.13-ocrmypdf-17.4.2 \
  /nix/store/wb1d550japb77am4lx6ygz3adi163r43-python3.13-ocrmypdf-17.4.2-dist \
  /nix/store/fgisc3i66njrmlx52p43rf16kvn28cwp-paperless-ngx-2.20.15 \
  /nix/store/jldj5izz44w502ff6wvaajbnjfijv4mr-paperless-ngx-2.20.15-dist \
  /nix/store/a5km7y2y315xwd4jis0yhgyy6y3w2lp4-python3.13-ocrmypdf-16.13.0 \
  /nix/store/6n09i5xv7y0wwwm54bh7zwk518smabq3-python3.13-ocrmypdf-16.13.0-dist \
  /nix/store/95xcdxzk5h4h8v51hanfaigs6fi2rrkr-python3.14-ocrmypdf-16.13.0 \
  /nix/store/m95hj8f1si02sg5dv5avapd2j45fzsh8-python3.14-ocrmypdf-16.13.0-dist \
  /nix/store/scz36g3ci88xd2rv5za8xc7332n885ay-python3.14-ocrmypdf-17.4.2 \
  /nix/store/ljsj4akfmnphwq4myp0nb0l51vyf3fgk-python3.14-ocrmypdf-17.4.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- jbig2enc
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
- scantpaper
- scantpaper.dist

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- jbig2enc
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
- scantpaper
- scantpaper.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist

  :white_check_mark: 9 packages built:

- jbig2enc
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist

---

Error logs: `x86_64-darwin`

python314Packages.ocrmypdf
<pre>......ssss....ssss.....ssssssssssssss..s.s...sss............s.ss.sssss.s [ 31%]
s..sss.................................................................. [ 42%]
...................s.................................................... [ 52%]
........................................................s....s.......... [ 63%]
..x..........ss..................ss..................................... [ 73%]
.............................sssssssssssssss.ss.........s............... [ 84%]
..........................sssss........................[gw1] node down: Not properly terminated
F
replacing crashed worker gw1

collecting: 3/4 workers
collecting: 3/4 workers.....
4 workers [683 items]  ....................ss.......s.......s........                                                                          [100%]
=================================== FAILURES ===================================
___________________________ tests/test_tesseract.py ____________________________
[gw1] darwin -- Python 3.14.3 /nix/store/9fbffrjs4wd3cy9ami06bdzvdh2fzkgk-python3-3.14.3/bin/python3.14
worker &#x27;gw1&#x27; crashed while running &#x27;tests/test_tesseract.py::test_skip_pages_does_not_replicate[graph_ocred.pdf]&#x27;
=========================== short test summary info ============================
FAILED tests/test_tesseract.py::test_skip_pages_does_not_replicate[graph_ocred.pdf] - worker &#x27;gw1&#x27; crashed while running &#x27;tests/test_tesseract.py::test_skip_pages_does_not_replicate[graph_ocred.pdf]&#x27;
======= 1 failed, 600 passed, 80 skipped, 3 xfailed in 661.56s (0:11:01) =======</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 11 packages built:

- jbig2enc
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
