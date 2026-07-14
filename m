From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stopit: fix build
Date: Tue, 14 Jul 2026 16:59:21 +0000
Message-ID: <541858.c4971824139@nixpkgs.nixlore.dev>
In-Reply-To: <541858@nixpkgs.nixlore.dev>
References: <541858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541858#issuecomment-4971824139
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 541858`
Commit: [`33a4ef86ec1d029513fa6c6a1ffd53e2c7003695`](https://github.com/NixOS/nixpkgs/commit/33a4ef86ec1d029513fa6c6a1ffd53e2c7003695) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33a4ef86ec1d029513fa6c6a1ffd53e2c7003695..pull/541858/head))
Merge: [`75f438f8af8fcfadd4863253d95476bbd20d635f`](https://github.com/NixOS/nixpkgs/commit/75f438f8af8fcfadd4863253d95476bbd20d635f)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29351423827/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/2brxa0hy2m1dbp12vpy0b9m6bgw440h2-python3.14-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/9c6zhc2wg6fsphb0s2an9vjan1ss0p31-python3.13-snakemake-logger-plugin-rich-0.4.2 \
  /nix/store/r4jbix1f5zy8gjy4cn2050knrpxwpa9s-python3.14-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/5vdk29y5pw0asgw9713r33n9m2rz6wgg-python3.14-snakemake-logger-plugin-rich-0.4.2-dist \
  /nix/store/ripzc9xadrm4cdnqll3my9g90nb7nrii-python3.13-stopit-1.1.2-dist \
  /nix/store/l90lg0y8jjy78p1vrykcy2iqn12jxvnf-python3.13-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/a0ra8ky64kjyfys464qjwp95ch0mkj4i-python3.14-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/g7y81s624pi2q2ilvw8bi7gs91vlby19-python3.14-snakemake-storage-plugin-xrootd-1.1.0-dist \
  /nix/store/pkwy6zjb2jxjf97rm8kgqpxc9jf8alwx-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/v8d37rfhy7pja7d1dl8ldqaghrc7wiyv-python3.13-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/gs08dg58pnh1pfmqk8vpdz524n54vlng-python3.14-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/qmsjnzvnvh13fck5730fcpqcn5svw21d-snakemake-9.23.1 \
  /nix/store/lxdji5yk2v73xzkwwr0npa0z9y3jbyiw-python3.13-snakemake-storage-plugin-xrootd-1.1.0 \
  /nix/store/3dyzsrh4kb21p4qm55q6n8sqml731pvm-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/mkdg3khhds3qx9dw2sg6p4qicf0mcaiz-python3.14-snakemake-storage-plugin-xrootd-1.1.0 \
  /nix/store/3b58k8vgdmzh7wzgza4l42ngx65zd6q0-python3.14-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/470cq3g56s9xxr43w6wmb09wflazk0rh-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/0212hwlkxxc7z9kiczkzabqqk22iddkr-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/0ma9f6lr01i0l38a2hm1bdhg8vab6i28-python3.13-snakemake-logger-plugin-rich-0.4.2-dist \
  /nix/store/bp655dcmfh82vmnckr55h1cvmzi976hd-snakemake-9.23.1-dist \
  /nix/store/2ab5dk8k4rjp7r0jm9lwixd3kwrq3mxd-python3.14-stopit-1.1.2-dist \
  /nix/store/62ldr5lnsqj5f6dxhz0dm8x2hnr10qwp-snakemake-9.23.1-dist \
  /nix/store/a3qja4bqi2gqknl8xvwjr7py1lqjbdyf-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/rix2abhs4xdc728pbsrsa09sla9129gh-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/2hi89797vz2xfbmswy1587r4z4wl9pvl-python3.14-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/305kij95xind9xg1qq12d2fzxdqrwcsg-snakemake-9.23.1 \
  /nix/store/9i8iry2dcvg3s32wzz6i9cpygabfyq3g-python3.14-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/gz321cchpc87y6mywq6iscf2lnw72psi-python3.13-snakemake-storage-plugin-xrootd-1.1.0-dist \
  /nix/store/ibbc6qfl4dra1g35cjhprf9rhcpfcsqw-python3.13-stopit-1.1.2 \
  /nix/store/zidf0k6jz3s9x3phafndv2wa5kkf3cin-python3.14-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/9ybr4m25zj4vjd51x6qw5j8p30fki1gd-python3.14-stopit-1.1.2 \
  /nix/store/l0aiwwx42hzlpzd87n7n9kxkzgjsirn8-python3.14-snakemake-logger-plugin-rich-0.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3bnmsb4p0sfvll184qi6x59yp7wn6dak-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/y5gdshm1zaf97dyckc1rca4j8yi8is4w-python3.14-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/nhl6gwig7g55836fikjn61zmlwp2igxj-python3.13-stopit-1.1.2-dist \
  /nix/store/qvwj28nxp0q7bv7hwj39n2h2d96801js-snakemake-9.23.1 \
  /nix/store/sqvxm5f645czwymghrlfgbd4jhldly1x-python3.14-stopit-1.1.2-dist \
  /nix/store/j57h4kqz1alch7b15p5m6g1a0jb06i57-python3.14-snakemake-logger-plugin-rich-0.4.2 \
  /nix/store/1riyq2x770w3z58v1j8yk88cg8nc3gyd-python3.13-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/rlqjvrfvgvkm7qn0mvwd3yh5n7gmkd8p-python3.13-snakemake-storage-plugin-xrootd-1.1.0-dist \
  /nix/store/1dpxpl9nmmyypbpp21k6743si3xlhq00-python3.14-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/6s439b8yyqzx4zbs2vp3jxzza5w27kpi-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/wz5qhx02w3ssg7pkbm28dl26vqb9h9wd-python3.14-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/7djsvilk4sq88mpiv483h9frp48xnvqr-python3.14-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/7dich3rlcvidx2305y5n5x71m2w7xxnw-python3.14-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/x73m4z44qgrsr48ii1cgjhs55ybz7aw1-python3.14-snakemake-logger-plugin-rich-0.4.2-dist \
  /nix/store/sd6j8fkg661y5f3dgk9rkfx3dakr9nrg-python3.13-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/5mn18qcnh4k5flb2m5zdjbcm2pi2s59a-snakemake-9.23.1 \
  /nix/store/xkq1vcly5g1bpjbiwfa7b7r6gdi6cbnl-python3.14-snakemake-storage-plugin-xrootd-1.1.0 \
  /nix/store/091jh2qzlcwgl2kbjchzxjygyzh67p6i-python3.14-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/9f440ckglznczxhaxpv4ni1n3mki7ipw-python3.13-snakemake-logger-plugin-rich-0.4.2 \
  /nix/store/3xj8mhqddwx9mdwv15qjnidgg9jv3xg3-python3.14-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/5alkmxpzbvwg8q8m5bwynpwaphkiyw7w-snakemake-9.23.1-dist \
  /nix/store/jh728lxjh4mb0n7bk8c6j73yzbz7s46m-snakemake-9.23.1-dist \
  /nix/store/0yy1ch3wzbnchm76wlxf75pw6r0fhsix-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/91bd7dzgbhfiayqigabx0q1l06k565q6-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/am1sxxa6qbjsxxazakv82plz2wmmq0hb-python3.14-stopit-1.1.2 \
  /nix/store/2hialglbmbi34dh3plv44wm0qaipn2jv-python3.13-snakemake-storage-plugin-xrootd-1.1.0 \
  /nix/store/z0hbg0v7zqacvyhj9gz1xv0d91acvrk0-python3.14-snakemake-storage-plugin-xrootd-1.1.0-dist \
  /nix/store/czlg8rcpf4hlp02lpd15sr150vlys91v-python3.13-stopit-1.1.2 \
  /nix/store/shlkhwvi4gkxd6fwzdwykk0q3q89q3d4-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/yas5j4pa4n1hsz9kzi8df15867z3js0y-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/cidcckwnvdad0gf5mqj42akxnphz8fps-python3.14-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/zljaqpwfrb72hj2rphk1xdvh46y6kj8d-python3.13-snakemake-logger-plugin-rich-0.4.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3sw6k3cfzcz3wq2a02q8mszabhg69kby-python3.14-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/f7dvg6pmndidc85sh8mazb2i7hqg2hyi-python3.14-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/j9ym78nr17h83dcd9xp2l7380scmfrkf-python3.14-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/5yk1pdabhdl0qrwdkjsyrcs8zfpam6wz-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/lsbrdmbhlk17ps0vcigwi28921k0cxis-python3.13-stopit-1.1.2-dist \
  /nix/store/4yfnyp2kpwcja96m6z3flpz7hcinly7l-snakemake-9.23.1-dist \
  /nix/store/pivrhl14mdpinwy05l6m3wl1xv0y0yqa-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/khkrr8bka6klydrq7pgx1n8gaz6yfyl1-python3.14-stopit-1.1.2-dist \
  /nix/store/qmqc7f1acgj6kxhk2nc1hb86gpa8s85s-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/gcqs59qxmig7lnfl37nqhw7sv88wfn0w-python3.13-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/6rvwqgfi58vb9vyms0jgg5vkj0cg5bzh-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/5pnyzczh5ny86f3lx2ly5szx25jams6r-python3.14-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/j834a399l8frsl60qrmwvnq2n6zvdr8l-python3.13-snakemake-logger-plugin-rich-0.4.2-dist \
  /nix/store/aw9c3zz3vx8hh1gkvnp3z3pyk9yk3fiw-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/mq8x48l4c3gw17hdnlb9l98l2ips9avg-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/qv696y4ysxip9651qab0pvz4b4f7ydm0-python3.14-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/vbbj17k4cp3ws8pc6mm5dq1p97fmbdzq-python3.13-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/dq1pz4j1fgxsx2acdihx0d7zh3djspjr-python3.14-snakemake-logger-plugin-rich-0.4.2-dist \
  /nix/store/y7barbiv2sgwz8arig4681850fwchv3x-snakemake-9.23.1-dist \
  /nix/store/mndjq4m63krqr39qcg904fy6gr7b0zcs-python3.14-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/vr1l60y8dxph2vw997b76avxaz0z08jl-snakemake-9.23.1 \
  /nix/store/lhbb71q265kgph0mrb788745r0cwbxli-python3.14-stopit-1.1.2 \
  /nix/store/73rqs9savx3v799m0a0nlyfxqh749hib-python3.14-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/yf3648mh9m03f368fr2zqrcpj7nr3zh1-python3.13-snakemake-logger-plugin-rich-0.4.2 \
  /nix/store/z1lmb16kc62nwa5ladf35q44cndhv83h-python3.14-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/nx5vqzmfv0b1kd5mxqvd1ic398gxs1q9-python3.14-snakemake-logger-plugin-rich-0.4.2 \
  /nix/store/gjlwycimhy8m93bhp5bi28z92dw0dzm9-python3.13-stopit-1.1.2 \
  /nix/store/5g5yf9wzfkh5cnvhr166f8m2kpv50l6s-snakemake-9.23.1
```
---
### `x86_64-linux`
:white_check_mark: 16 packages built:

- python313Packages.snakemake
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.stopit
- snakemake (python314Packages.snakemake)
- python314Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake-storage-plugin-fs
- python314Packages.snakemake-storage-plugin-http
- python314Packages.snakemake-storage-plugin-s3
- python314Packages.snakemake-storage-plugin-xrootd
- python314Packages.stopit

---
### `aarch64-linux`
:white_check_mark: 16 packages built:

- python313Packages.snakemake
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.stopit
- snakemake (python314Packages.snakemake)
- python314Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake-storage-plugin-fs
- python314Packages.snakemake-storage-plugin-http
- python314Packages.snakemake-storage-plugin-s3
- python314Packages.snakemake-storage-plugin-xrootd
- python314Packages.stopit

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 14 packages built:

- python313Packages.snakemake
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.stopit
- snakemake (python314Packages.snakemake)
- python314Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake-storage-plugin-fs
- python314Packages.snakemake-storage-plugin-http
- python314Packages.snakemake-storage-plugin-s3
- python314Packages.stopit
