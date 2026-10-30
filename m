From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapp-symbolic-icons: 1.1.0 -> 1.1.1
Date: Fri, 30 Oct 2026 05:15:57 +0000
Message-ID: <580761.c6515570152@nixpkgs.nixlore.dev>
In-Reply-To: <580761@nixpkgs.nixlore.dev>
References: <580761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580761#issuecomment-6515570152
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580761`
Commit: [`4e1ea57a260ef0ec53094a0b6faabbbd7fdf1122`](https://github.com/NixOS/nixpkgs/commit/4e1ea57a260ef0ec53094a0b6faabbbd7fdf1122) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e1ea57a260ef0ec53094a0b6faabbbd7fdf1122..pull/580761/head))
Merge: [`689f587e05a3aa4530e8c8229c465a2a109a4115`](https://github.com/NixOS/nixpkgs/commit/689f587e05a3aa4530e8c8229c465a2a109a4115)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41006692728/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3zrgi3ydx8kyv2zj2scj7hda4yssi2ih-sticky-1.33 \
  /nix/store/0gl7hava8lddzlkbdg08jfr8v6n4f30c-themechanger-0.12.1 \
  /nix/store/4db5lhxqk7sdkdfxgf0ywyz0vp58wqgl-nemo-preview-6.6.0 \
  /nix/store/1nrw9b39vm5p6zxzmgymv7qv7q4wiarb-pix-3.4.11 \
  /nix/store/iwhhhk8lbnnyxh7khwwabkfw5d327b5a-gnome-online-accounts-gtk-3.50.11 \
  /nix/store/ch3ksjphbcvfq2f4bk4lqan28b4vjgh6-nemo-6.6.4 \
  /nix/store/bvnjgjdmgi3gnyari7mj65ibimqs344k-nemo-6.6.4-dev \
  /nix/store/xwmyx62db7vikpi9jsk5x362bi451q99-cinnamon-6.6.9 \
  /nix/store/m5jip6kwxrj5qwr7xffai3qi9c6bxj77-superlight-1.0.1 \
  /nix/store/k2zgsmakz5bqwfdgj5cvm129lj8qq17y-xepub-1.0.2 \
  /nix/store/jnfzman508r86i4ics5i2274pin66shr-hypnotix-5.7 \
  /nix/store/xsqlj8ri37zwlzn7fhxmid75rflsfgpi-warpinator-2.0.5 \
  /nix/store/5a0g1az9ihks7rabcq93iggy65djm106-bulky-4.2 \
  /nix/store/lg7czhbm7iyz6ddhcml6h8vgjrhqcpb8-nemo-6.6.4-man \
  /nix/store/pqkw50cmk532xsixf85zzzh6kxbpm4zl-nemo-fileroller-6.6.0 \
  /nix/store/0jkwi7fik186nip936yckcg3cvs3pqsz-xreader-4.6.9 \
  /nix/store/0lb6f3j86skfpx1kiv1xsq4xgsinfi50-nemo-with-extensions-6.6.4 \
  /nix/store/2pvxvfz99372wim8i7sipyib2a3zp38r-lightdm-slick-greeter-2.2.7 \
  /nix/store/5gfys0na52ji6qpj07ann6ws0pzw5kji-cinnamon-screensaver-6.6.1 \
  /nix/store/71lihgzwnvqdafjf98a1jb1ks3pmp98w-xviewer-3.4.17 \
  /nix/store/q7pgzrxbzwsqmwy0r2rr99n3n7dfmrgs-xapp-symbolic-icons-1.1.1 \
  /nix/store/ykzzwgykv05dazxcr9iamjv74fzpf80x-nemo-seahorse-6.6.0 \
  /nix/store/7daacacivdy2m72lxp15wi28hmh33r1w-xed-editor-3.9.0 \
  /nix/store/albv74x6ns22bpdl1d5dm6bfyn1pd6gv-cinnamon-gsettings-overrides \
  /nix/store/zbmvs03zai69m26cz960py6vy1wx85si-nemo-python-6.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0h0gp6mz9w3n6n87jxy5gyifyjlsk2kl-cinnamon-screensaver-6.6.1 \
  /nix/store/50xkcv9zd76dzzmx5q7pks31an6agsz2-nemo-6.6.4-dev \
  /nix/store/bpk6dxgqrhwpb7vdmkqhc0mlyr09zym4-nemo-preview-6.6.0 \
  /nix/store/whw0xf066sljkdw0jmkdk21f68yxng67-gnome-online-accounts-gtk-3.50.11 \
  /nix/store/swnkkxfzj9xffpjn2snb3352wz46i2cc-nemo-with-extensions-6.6.4 \
  /nix/store/pw89pzkwprxsyddihnb84ysad8z1xzkz-lightdm-slick-greeter-2.2.7 \
  /nix/store/z7046j2jl3f87iqq7bhmhhdg08g10bf9-nemo-6.6.4-man \
  /nix/store/g816xbsi30d1c2n484qvpfidzfckbng3-xapp-symbolic-icons-1.1.1 \
  /nix/store/4j26hz4nf54p9cc4yhd265362ldhnqnc-cinnamon-6.6.9 \
  /nix/store/hglz7l7fw5k4ni8gxggd72dk5sh8af3k-cinnamon-gsettings-overrides \
  /nix/store/h19qa3qk7n6xy3wfrcy9pnn3d8aabprf-xepub-1.0.2 \
  /nix/store/8p9w5cy56ysw47grskskr1756s9n3bx6-pix-3.4.11 \
  /nix/store/qz88pkkjxx458vzif31wxbp3zm70hl6m-bulky-4.2 \
  /nix/store/333xyjzhsc3c9xpwdkj57j9aphpajysw-xreader-4.6.9 \
  /nix/store/whk83kwla623p1pxyj1gc1mkbj4xknsa-sticky-1.33 \
  /nix/store/wvv86wqp3dihswspra00mgbz8j4yb5cw-xviewer-3.4.17 \
  /nix/store/lfbp5dhqg71y9ddfmyawb6jjqp4jvn44-hypnotix-5.7 \
  /nix/store/jm33mn3mmlrs4cb7c0qnmzy5bardpprw-xed-editor-3.9.0 \
  /nix/store/07r3c2rq5mk4510h0frn91ixaldna1xp-themechanger-0.12.1 \
  /nix/store/dsf1frh5z8bazyr8fpc68wklrq3ihz6m-nemo-fileroller-6.6.0 \
  /nix/store/ijgxlhsvqpsczjnrv3v79dvk2m8180rj-nemo-6.6.4 \
  /nix/store/5nvgpk7yp7zn8dd9r03r0198y7aa1dxf-nemo-seahorse-6.6.0 \
  /nix/store/p2zz0038522qghav66r3d45mhing1fz1-nemo-python-6.6.0 \
  /nix/store/jrryxr44s1cfszfy07lnn5fs5m2n2w8i-warpinator-2.0.5 \
  /nix/store/b6bxcmrnww8fqs45xh7ydzk2p56iq7sh-superlight-1.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 23 packages built:

- bulky
- cinnamon
- gnome-online-accounts-gtk
- cinnamon-screensaver
- lightdm-slick-greeter
- nemo
- cinnamon-gsettings-overrides
- nemo-preview
- nemo-python
- nemo-fileroller
- nemo-seahorse
- nemo-with-extensions
- sticky
- superlight
- pix
- themechanger
- xapp-symbolic-icons
- xed-editor
- xepub
- xreader
- xviewer
- warpinator
- hypnotix

---
### `aarch64-linux`

  :white_check_mark: 23 packages built:

- bulky
- cinnamon
- gnome-online-accounts-gtk
- cinnamon-gsettings-overrides
- lightdm-slick-greeter
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- cinnamon-screensaver
- sticky
- superlight
- pix
- warpinator
- xapp-symbolic-icons
- xed-editor
- xepub
- xreader
- xviewer
- hypnotix
- themechanger
