From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyinstaller-hooks-contrib: 2026.8 -> 2026.11
Date: Sun, 25 Oct 2026 09:20:23 +0000
Message-ID: <578175.c6395873684@nixpkgs.nixlore.dev>
In-Reply-To: <578175@nixpkgs.nixlore.dev>
References: <578175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578175#issuecomment-6395873684
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578175`
Commit: [`bb912e6c86d2f9529da282ec30b5b6018d7c81e6`](https://github.com/NixOS/nixpkgs/commit/bb912e6c86d2f9529da282ec30b5b6018d7c81e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb912e6c86d2f9529da282ec30b5b6018d7c81e6..pull/578175/head))
Merge: [`53fecee73ff0bb915c07f414da2d5335072490fe`](https://github.com/NixOS/nixpkgs/commit/53fecee73ff0bb915c07f414da2d5335072490fe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40179484182/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w7h4l5hid36kaxxadz0aw94c08k30h25-python3.13-isocodes-2026.9.2-dist \
  /nix/store/qp4r3npjjyzfn09m4zp9rkwmrbp50gqh-inventree-part-import-1.9.2-dist \
  /nix/store/ja08mvxwwhqmn187kq8msw87xjbnprbx-python3.14-isocodes-2026.9.2-dist \
  /nix/store/mgvxbsjz0lsaqhqax5ai74g4d4zlqavh-python3.13-isocodes-2026.9.2 \
  /nix/store/pg537v8mjqh887d9jp44n8cqmbjza0v9-friture-0.54 \
  /nix/store/qgpl254lh6bkwz4l4gmrz7lhic4z9akv-python3.14-isocodes-2026.9.2 \
  /nix/store/wccd7qsm4pd0p47x0iz3a8g9zi7p81sy-python3.14-pyinstaller-6.22.3 \
  /nix/store/p4aai47rmmf4j724ifj8ni82q61c82p5-python3.14-pyinstaller-6.22.3-dist \
  /nix/store/n487yigfh1gl0ry08jl4ma1wfm9i44ng-python3.14-pyinstaller-hooks-contrib-2026.9 \
  /nix/store/070ymsiqkf0jw22h5df31yanrs63wm86-python3.13-pyinstaller-hooks-contrib-2026.9-dist \
  /nix/store/lrqi44vdq094aswn692ddb4k0gsksp60-python3.13-pyinstaller-hooks-contrib-2026.9 \
  /nix/store/65b1z4rgjy5l48yiyrnwy82fw1aanrrf-python3.13-pyinstaller-6.22.3-dist \
  /nix/store/9xylc025r9gq9np3s9a3cvmml2g9nm42-pyfa-2.69.3 \
  /nix/store/z6k8ngrmzmpm9hcw531nhjmmd1mqhdd4-pixelflasher-10.0.0.0 \
  /nix/store/dxhsxryjgr858w6p3f734zk4a3qnafwq-friture-0.54-dist \
  /nix/store/6985wmms90n56vddz4vw4dnivhn2wjzf-python3.13-pyinstaller-6.22.3 \
  /nix/store/qvjkchs63sr4ggpli5fspk03rycvmirr-python3.14-pyinstaller-hooks-contrib-2026.9-dist \
  /nix/store/30hfwd1gp19x15rmmnbi4j2ayi42zv1l-inventree-part-import-1.9.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mds1ap43x9j1qsclhnv3q75d54nd68yg-python3.13-pyinstaller-6.22.3-dist \
  /nix/store/vg79lslvk8ihwxf2dmg82pivszbwg0yi-inventree-part-import-1.9.2-dist \
  /nix/store/5b3m2rs9vl4b91mfs9ans1mw6pff7qqz-python3.14-pyinstaller-hooks-contrib-2026.9 \
  /nix/store/c5dxc79hhvwf1ibgbljj36mz20mbgrv1-python3.14-pyinstaller-6.22.3-dist \
  /nix/store/l790j8xpkrm16m5gacaxbp4405c2b56a-python3.14-isocodes-2026.9.2 \
  /nix/store/hbvrr6ra2ifjrxrm39am62k7frx0fy4p-pixelflasher-10.0.0.0 \
  /nix/store/lqrxff697cw6r2m59ncwn9rscsk8lhh1-python3.14-pyinstaller-6.22.3 \
  /nix/store/g78hzw4sz3pbjcxx8c40axdks1gbv1h2-friture-0.54-dist \
  /nix/store/xlqn0g5ca0wyphybx31c3dnsrajxzldq-python3.13-pyinstaller-hooks-contrib-2026.9 \
  /nix/store/wz38mh2g5avjx2p2xkknn4hk4dhkng70-python3.14-isocodes-2026.9.2-dist \
  /nix/store/51zwassdx3rc6c5a6b736gz70k1vjazc-python3.13-isocodes-2026.9.2-dist \
  /nix/store/byzw45s5j1cyjj3b7mdzdi64h3202wz5-friture-0.54 \
  /nix/store/qvpamkb1whazbw946lhr0dd1mqbvpgrm-python3.13-pyinstaller-6.22.3 \
  /nix/store/z4dp8b9p2fgxx3hlqgydalfb1i0ac5rm-python3.14-pyinstaller-hooks-contrib-2026.9-dist \
  /nix/store/d2jw8kkx0qyxfqdln5dmfby6qv12324a-python3.13-isocodes-2026.9.2 \
  /nix/store/6k21q0m04najmxzjcg971war21nyms7l-inventree-part-import-1.9.2 \
  /nix/store/6cqaf1iw2ksx43qjmcwj5h1z338f4zn7-python3.13-pyinstaller-hooks-contrib-2026.9-dist \
  /nix/store/9bs6hln8dx820xa0ai4qhv0dpps3dh09-pyfa-2.69.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2fb0s2wgws85ndrvl0adj871iw5932x4-python3.14-pyinstaller-hooks-contrib-2026.9 \
  /nix/store/xr4z6yiw9jkk54ns48kk9g4gdy2czrnx-python3.14-pyinstaller-6.22.3 \
  /nix/store/xgcwxb1wj41f79fyyi5050jviq8dfj1j-python3.13-pyinstaller-6.22.3 \
  /nix/store/yywjg18mql728cp6vyl0n17cibvl1a8n-python3.14-pyinstaller-hooks-contrib-2026.9-dist \
  /nix/store/vb3jr09m4s4jhwxzvriqx5g81vyiq5g6-python3.13-pyinstaller-6.22.3-dist \
  /nix/store/jnw977gh8bias3y6vr530mzklh7gyzyn-python3.13-pyinstaller-hooks-contrib-2026.9 \
  /nix/store/cvh80bdcc179r42k4cbb2akgldb33ik5-python3.14-pyinstaller-6.22.3-dist \
  /nix/store/xmc80d56irx10zf1kmba96sk30qsrdrq-python3.13-pyinstaller-hooks-contrib-2026.9-dist
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- inventree-part-import
- friture
- python313Packages.isocodes
- python313Packages.pyinstaller
- python313Packages.pyinstaller-hooks-contrib
- python314Packages.isocodes
- python314Packages.pyinstaller
- python314Packages.pyinstaller-hooks-contrib
- pixelflasher
- pyfa

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- inventree-part-import
- friture
- python313Packages.isocodes
- python313Packages.pyinstaller
- python313Packages.pyinstaller-hooks-contrib
- python314Packages.isocodes
- python314Packages.pyinstaller
- python314Packages.pyinstaller-hooks-contrib
- pixelflasher
- pyfa

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.pyinstaller
- python313Packages.pyinstaller-hooks-contrib
- python314Packages.pyinstaller
- python314Packages.pyinstaller-hooks-contrib
