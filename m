From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.microsoft-kiota-http: 1.16.0 -> 1.17.0
Date: Sat, 07 Nov 2026 08:49:08 +0000
Message-ID: <584199.c6704686551@nixpkgs.nixlore.dev>
In-Reply-To: <584199@nixpkgs.nixlore.dev>
References: <584199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584199#issuecomment-6704686551
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584199`
Commit: [`54d1b5d31f6abc7021f6c38109dc828f98b64a97`](https://github.com/NixOS/nixpkgs/commit/54d1b5d31f6abc7021f6c38109dc828f98b64a97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54d1b5d31f6abc7021f6c38109dc828f98b64a97..pull/584199/head))
Merge: [`db295ddef7182832e66d169937e648ad6f011d50`](https://github.com/NixOS/nixpkgs/commit/db295ddef7182832e66d169937e648ad6f011d50)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42352943496/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/adhc71yk0a5shg9yhp8mha42kvb1xxpn-python3.14-msgraph-core-1.5.3 \
  /nix/store/3ya56461wlfzkn9pv5vsrkz1i6ga18cw-python3.13-msgraph-core-1.5.3 \
  /nix/store/8pr2s3f07z5hxwqcmbcwf6yak0hy4f65-python3.13-msgraph-core-1.5.3-dist \
  /nix/store/257z1azxmnv2cjqfi0rxxwg21cplshfz-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/9v25pd2zdlii1d7bbm1kvhw8r87sh976-python3.14-parsedmarc-11.0.4 \
  /nix/store/5hgb6qdjh8gf3dhb3alghh4zzag62p57-python3.14-mailsuite-2.3.2 \
  /nix/store/s6110dgkkz64byi6dny63kniz3zrqz86-python3.13-microsoft-kiota-http-1.17.0-dist \
  /nix/store/0x1axyv5xqcya8cy2r0swngbyvhnypm0-python3.14-msgraph-core-1.5.3-dist \
  /nix/store/04nccpsyacn9qjz1s7zdvdi17nrw1ckf-python3.13-msgraph-sdk-1.65.0-dist \
  /nix/store/nn2qrpi5p8vkbh4w7d89xppmfq6fxc8p-python3.14-msgraph-sdk-1.65.0 \
  /nix/store/4py32qmy8yahanpdsrnhx5ccmq4wwrbv-prowler-5.47.0 \
  /nix/store/6laj83kqf5lzhlvb9820k7xgmyshlwhr-python3.14-mailsuite-2.3.2-dist \
  /nix/store/krwz7h024w0vmkb7ljkaawj00i35r8w5-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/am8h5iijlxdp33s0s93947rnpr20rm0f-python3.13-mailsuite-2.3.2-dist \
  /nix/store/7nfyrjgy2z539pv8q7gryxih7nwpw0j8-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/i3vggxynj6wkccjqlxqrw2cjzqgnwx58-python3.14-parsedmarc-11.0.4 \
  /nix/store/6iha8fbawsbq8j52s0pjsyrnrgmypadf-python3.14-microsoft-kiota-http-1.17.0-dist \
  /nix/store/dbb8aykc0gmvnj7k92y3n5q03asg6x5i-python3.14-msgraph-sdk-1.65.0-dist \
  /nix/store/w43jh1bdcl8pycmxwygk8h7lmrg7df4n-python3.13-parsedmarc-11.0.4 \
  /nix/store/s852pfzwj3gh2drwml3nb6m1gkvbczlw-prowler-5.47.0-dist \
  /nix/store/pjcjg3s8hp0fhczzzdh2sxmy71nyxh8g-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/q791jrn9ayfxjv30acmz6jkxrvmwh7nc-python3.13-msgraph-sdk-1.65.0 \
  /nix/store/bsnskjq2j00yparlybbxa11lx1pldpj4-python3.14-microsoft-kiota-http-1.17.0 \
  /nix/store/1fnpg89nhn3q69kmqrgrs27wr5s6y1kf-scoutsuite-5.14.0-dist \
  /nix/store/hy1mqdaffbx299yzjy1pcz4285s56z3z-python3.13-mailsuite-2.3.2 \
  /nix/store/84fd7i4ig05wwvrf4n7jz0vvyhakc5rp-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/a4k2yysspkwra020iyaf2lv9xcmcisrj-python3.13-microsoft-kiota-http-1.17.0 \
  /nix/store/zz1503798gywcph4ndzlsq0wykzl2nvb-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/lmbbp4ak1kx8h1ba8v8b1y3m7qb45y6a-scoutsuite-5.14.0 \
  /nix/store/m2yp5z2py90rrw9ih5n83mjgsfagz38s-authentik-2026.5.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/79iy5nnq3wq12pnp7bgrb5xpcq51sxm3-python3.13-parsedmarc-11.0.4 \
  /nix/store/y5rrpvrjg1ndh5zrgc679pgpbjlj024j-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/ig6wi9yr5aq0k111vzl19am4ar79fmjs-prowler-5.47.0 \
  /nix/store/7v66nhi8sxi2gjiwrhlylfxamdkpwf09-prowler-5.47.0-dist \
  /nix/store/lycrw6j1gbkg742mgb0ps1k92xrr8pz8-python3.14-mailsuite-2.3.2-dist \
  /nix/store/dl3gx1xixvlcjw1zcqhzd47zcxial4fa-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/5n92jzizj9npdvvw1n5p4zvbg3f47rhx-authentik-2026.5.6 \
  /nix/store/wjjw91vr0ig8fcvqs2lbnvi2mg0w0gr3-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/s3c7aav6z7k5ihila7c3wplmq4v9f303-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/7vgp546j9jb6f0yvxfkpp13mqsppw28j-python3.13-microsoft-kiota-http-1.17.0 \
  /nix/store/h7zvvbcz4df3m6y7m36q20kx4p7w4cqp-python3.14-parsedmarc-11.0.4 \
  /nix/store/xr02zl92qlmyhsax3il6lhcbsr6k81c0-python3.13-msgraph-sdk-1.65.0-dist \
  /nix/store/371wnfrdq4sl3ad0glfmk0v8kx45q3da-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/mc9lc21h1vpr2xj8bi3m4k0s6lb9y4kl-python3.14-microsoft-kiota-http-1.17.0-dist \
  /nix/store/z2f4gp6xgch2pz07rqh0j1zd9cy1b02y-python3.14-msgraph-sdk-1.65.0 \
  /nix/store/8j6rk0a4r0d2iyisspiza9706n46ra5j-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/4psl46k0wrdfyab91bwqhmrfz74j5py0-python3.14-microsoft-kiota-http-1.17.0 \
  /nix/store/38gs5i9wz98llyy8n06r183z9di6fj4c-python3.13-msgraph-sdk-1.65.0 \
  /nix/store/7gvskj8m4v1ws3ymb89zjhaijm25638h-scoutsuite-5.14.0 \
  /nix/store/xnhha1kcsaaf1v2p6p8q8044k1113x8b-python3.13-msgraph-core-1.5.3-dist \
  /nix/store/qiz054wm6qrs6i05fsldkj7ffvcrmsr2-python3.14-msgraph-sdk-1.65.0-dist \
  /nix/store/y8n3f1h8nc1rwg2vyks1hbjcs28psy6z-python3.14-msgraph-core-1.5.3-dist \
  /nix/store/n4v35pnsg9b6j4mnqrpb340kcvhzqk4x-python3.14-mailsuite-2.3.2 \
  /nix/store/hbvgyrqhz2sr4hwsbvzkcy0r83j3lg7z-python3.14-parsedmarc-11.0.4 \
  /nix/store/3pl4f16sff6xd3c2sjsnnb01ab120w51-python3.14-msgraph-core-1.5.3 \
  /nix/store/kvqpr4wjv2p3ya8006q1s84slccwg992-scoutsuite-5.14.0-dist \
  /nix/store/f5pp9s001lccckg15rbix3sdjwvpk6vp-python3.13-mailsuite-2.3.2 \
  /nix/store/01nyyb4kpgnr5iyj41i8smx7rh75drc8-python3.13-msgraph-core-1.5.3 \
  /nix/store/9qn3ssx90b609rgymn8aryw7k9iiabd8-python3.13-microsoft-kiota-http-1.17.0-dist \
  /nix/store/w54lx4i68s70z3lshkyc5m38abimyf41-python3.13-mailsuite-2.3.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i63c6gxc8d833flapzgsna3p928s18hb-python3.14-parsedmarc-11.0.4 \
  /nix/store/lzivkd4ppd9ls2mx8a0wnnkgx8yq5yga-python3.13-msgraph-core-1.5.3 \
  /nix/store/2x4kvwkjfc5yydn7vn3r03kk9ic2cyly-python3.13-microsoft-kiota-http-1.17.0 \
  /nix/store/lc2cn9ll2xkv5a2095lgswixwblxy0zv-python3.14-microsoft-kiota-http-1.17.0-dist \
  /nix/store/pv6q058zyrlhz59jzyar41bgfpr7nwsd-scoutsuite-5.14.0 \
  /nix/store/b6plxqp3wgxv0mi767dag4wkrsxhy9ql-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/kij91rhlvkd0qfpbygk93rh9f01c70yv-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/0rn9q6cfwzg3s7dzjh5ryiy21dxfvczz-python3.14-parsedmarc-11.0.4 \
  /nix/store/a6b3wjzvg961wmz2j2x2xms1k92z519i-prowler-5.47.0-dist \
  /nix/store/78106fx99msc5hqp2ydv14xv0h8qpsqf-prowler-5.47.0 \
  /nix/store/ngmm46xy65bl9fgw3nbqa6gwzqr6q5pw-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/wpxwicds254i0px81yg49k1c6hnvg0cj-python3.14-mailsuite-2.3.2-dist \
  /nix/store/5f9s8wl6bkzpqffdl8hsmh2b9a206sr9-python3.14-msgraph-sdk-1.65.0-dist \
  /nix/store/q792nlc0nf9iwir4c6rwphlmys909cb0-scoutsuite-5.14.0-dist \
  /nix/store/gx5ql1gaw7ily31cm0s2lwds95lclqay-python3.13-msgraph-sdk-1.65.0 \
  /nix/store/0wca6fxmkaavbjri3np2zpi3s9rnd4ff-python3.13-mailsuite-2.3.2-dist \
  /nix/store/k4c8x55bnjn7sc4g1llndzpi1myy32pn-python3.13-msgraph-core-1.5.3-dist \
  /nix/store/cwq2b4hciaz6d690li0zx25xvrqmvf5d-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/4k9y6rk49k8b0f52ifnlj2xh8lmrlqr4-python3.13-parsedmarc-11.0.4 \
  /nix/store/32zjh4szlrc6svdlw262b8libvxg9v6b-python3.13-microsoft-kiota-http-1.17.0-dist \
  /nix/store/zikpl7j3swq7kn7x2fmibimkfx8p2g6i-python3.13-mailsuite-2.3.2 \
  /nix/store/b1in0cwd1q1d9745qyfsa7fybdmzx4n3-python3.14-mailsuite-2.3.2 \
  /nix/store/b4wndldz756khxl9r6hjnf8sf51b8zhb-python3.14-msgraph-core-1.5.3 \
  /nix/store/wjr8w29i8va1gwvifym2qgmzflyascfs-python3.14-microsoft-kiota-http-1.17.0 \
  /nix/store/1g79xfh8shdqahg38wxvcza49p2cacaf-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/0m0x5grr8l0f4wczk5zw630whycy67vm-python3.13-msgraph-sdk-1.65.0-dist \
  /nix/store/16zagnsq3f1k95brfmyvgb64d04k7fzy-python3.14-msgraph-core-1.5.3-dist \
  /nix/store/944lmfj7msppnsq0agaghknl86ydhc8a-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/bd9nc0s79vb82nm6xmcg9gcf8q4kjbaj-python3.14-msgraph-sdk-1.65.0
```
---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- parsedmarc
- python313Packages.mailsuite
- python313Packages.microsoft-kiota-http
- python313Packages.msgraph-core
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python314Packages.mailsuite
- python314Packages.microsoft-kiota-http
- python314Packages.msgraph-core
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
- prowler
- scoutsuite
- authentik

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- parsedmarc
- authentik
- python313Packages.microsoft-kiota-http
- python313Packages.msgraph-core
- python313Packages.msgraph-sdk
- python313Packages.mailsuite
- python314Packages.mailsuite
- python314Packages.microsoft-kiota-http
- python314Packages.msgraph-core
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
- scoutsuite
- prowler
- python313Packages.parsedmarc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 13 packages built:

- parsedmarc
- prowler
- python313Packages.mailsuite
- python313Packages.microsoft-kiota-http
- python313Packages.msgraph-core
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python314Packages.mailsuite
- python314Packages.microsoft-kiota-http
- python314Packages.msgraph-core
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
- scoutsuite
