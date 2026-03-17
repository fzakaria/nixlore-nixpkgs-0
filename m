From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openrazer: 3.11.0 -> 3.12.0
Date: Tue, 17 Mar 2026 22:22:14 +0000
Message-ID: <500845.c4078336625@nixpkgs.nixlore.dev>
In-Reply-To: <500845@nixpkgs.nixlore.dev>
References: <500845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500845#issuecomment-4078336625
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500845`
Commit: [`8ae7277f0e8c51181aee9976902d9bd2aebe20e0`](https://github.com/NixOS/nixpkgs/commit/8ae7277f0e8c51181aee9976902d9bd2aebe20e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ae7277f0e8c51181aee9976902d9bd2aebe20e0..pull/500845/head))
Merge: [`76c210d6d5066faf750bb3850f2982b390095386`](https://github.com/NixOS/nixpkgs/commit/76c210d6d5066faf750bb3850f2982b390095386)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23218985983

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500845-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dchl91qvzli1skkm7s46gss6w9fhbqq2-openrazer-3.12.0-5.10.252 \
  /nix/store/pay1f19lclz66b0izi5knrx7ln4icfqx-openrazer-3.12.0-5.15.202 \
  /nix/store/lf4w3cjnya6jv3lnfawmfgv6kikxnmvy-openrazer-3.12.0-6.1.166 \
  /nix/store/jymy3cc3fpcpndrr272dxznqkwdb5hgv-openrazer-3.12.0-6.12.77 \
  /nix/store/qvrisvn1rsy70v828s3mpafk76n9dd3j-openrazer-3.12.0-6.6.129 \
  /nix/store/yzgfrvvvg5v60b1v56y3jisy1z061sxc-openrazer-3.12.0-6.12.69 \
  /nix/store/z9lryl4sjbaha77hhwni196awpki8lm8-openrazer-3.12.0-6.18.18 \
  /nix/store/52yxfln43sksnkxa21kmy993qbqgipks-openrazer-3.12.0-6.19.8 \
  /nix/store/4m4vq1ipkw3nzh4sfbcw87h0dmprp59z-openrazer-3.12.0-6.18.18 \
  /nix/store/vzkl81yshp330rkwysrh3hds6hlplhnj-openrazer-3.12.0-6.19.8 \
  /nix/store/ki7v9n5gs3ngx0gx65pbb7zzyix8xfwa-openrazer-3.12.0-6.18.13 \
  /nix/store/9csr709pc2yzrzv5lmagkpgpdd7xnir9-python3.13-openrazer-daemon-3.12.0 \
  /nix/store/d6mmk8vys7nhnsl0jvm661imxk8ff45g-python3.13-openrazer-daemon-3.12.0-dist \
  /nix/store/dixfyjxdipj88ql0w7srv7av23wj3l3s-python3.13-openrazer-daemon-3.12.0-man \
  /nix/store/g88hfd70swmdwycqhj0ixdskz1bnmyd7-polychromatic-0.9.3 \
  /nix/store/s2858n53hbk0sdmd5n3x99jqyajr84yy-python3.13-openrazer-3.12.0 \
  /nix/store/59jclnldb1sr4hm3hp6q8zl900c3899b-python3.13-openrazer-3.12.0-dist \
  /nix/store/awrfpnbilrs9rnzqz5h597zb0vf77mwd-python3.14-openrazer-daemon-3.12.0 \
  /nix/store/fdjy7m75m8zllc845rc15dm28cl9myfh-python3.14-openrazer-daemon-3.12.0-dist \
  /nix/store/8xvlnd7sv19jmpyd77nkczpfsvs1mwfs-python3.14-openrazer-daemon-3.12.0-man \
  /nix/store/hax31s02yjrws6cmk1xhh8l1n4hxi5sp-python3.14-openrazer-3.12.0 \
  /nix/store/nkjygq65lanwd2j0mv68limz57jij703-python3.14-openrazer-3.12.0-dist \
  /nix/store/sfzmy22w7ls1gh6b61bnr3x2s0hppc7j-razer-cli-2.3.0 \
  /nix/store/ah3g4p34bqnrn6vfan76412c9rzaczb2-razer-cli-2.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500845-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nazcc4mwn9k54b9s9ahvh9qq603dbqrn-openrazer-3.12.0-5.10.252 \
  /nix/store/q0hq3n2rg2h01jp5gvkp6chgsb9ap4h0-openrazer-3.12.0-5.15.202 \
  /nix/store/zhfhgy0rb2rc0sjy6zslrdc90v5x00g8-openrazer-3.12.0-6.1.166 \
  /nix/store/vahjqby40gylc611kfz5czx543pw5ba8-openrazer-3.12.0-6.12.77 \
  /nix/store/l22j8n1xhsvv459sww78p3cvn8q1rpqy-openrazer-3.12.0-6.6.129 \
  /nix/store/rjsfiyy5xmqcjab1jnhhri3g382rh8w0-openrazer-3.12.0-6.12.69 \
  /nix/store/gpqm8lar7aj6jhynhz2nl6frhci7a94j-openrazer-3.12.0-6.18.18 \
  /nix/store/wffl3vy02hnlf4qzpmm0p15sp71pidkb-openrazer-3.12.0-6.19.8 \
  /nix/store/ar77bbhshas0r8sk7cymciq2zyk75270-python3.13-openrazer-daemon-3.12.0 \
  /nix/store/1f7kymp3g6dvyf7lm9f1ivyxj4q1sivg-python3.13-openrazer-daemon-3.12.0-dist \
  /nix/store/r1nzn542jhjsy5vi6y0j1jrafxpcbakg-python3.13-openrazer-daemon-3.12.0-man \
  /nix/store/ixm5cy02cpm291hj912dlw0jiakfxckm-polychromatic-0.9.3 \
  /nix/store/ih3x8gvcai9377swckk0881mdcx8dj1w-python3.13-openrazer-3.12.0 \
  /nix/store/762262b4pm3zi4jkmck1axsg5yj2dz7p-python3.13-openrazer-3.12.0-dist \
  /nix/store/hmvp0ihzr8fipga7y8nfqpb8yndqwg13-python3.14-openrazer-3.12.0 \
  /nix/store/a6r0wigxb8r1617grp6wsxdhlwa6g0zr-python3.14-openrazer-daemon-3.12.0 \
  /nix/store/jd0ms2af37b3csshdapcfdp3lszvgpwm-python3.14-openrazer-daemon-3.12.0-dist \
  /nix/store/4a3wbhlzf0npalgv6akak499lkqzbc7s-python3.14-openrazer-daemon-3.12.0-man \
  /nix/store/1js82n3l1jicgjjdh46kgazdjdibqs4h-python3.14-openrazer-3.12.0-dist \
  /nix/store/m296nd7cbvd1g6smg27jsr469kyssp9r-razer-cli-2.3.0 \
  /nix/store/3qipj3098bww0kdydvh03h06viyl2f58-razer-cli-2.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- linuxKernel.packages.linux_5_10.openrazer
- linuxKernel.packages.linux_5_15.openrazer
- linuxKernel.packages.linux_6_1.openrazer
- linuxKernel.packages.linux_6_12.openrazer
- linuxKernel.packages.linux_hardened.openrazer (linuxKernel.packages.linux_6_12_hardened.openrazer)
- linuxPackages.openrazer (linuxKernel.packages.linux_6_18.openrazer)
- linuxPackages_latest.openrazer (linuxKernel.packages.linux_6_19.openrazer)
- linuxKernel.packages.linux_6_6.openrazer
- linuxPackages_xanmod.openrazer (linuxKernel.packages.linux_xanmod.openrazer)
- linuxPackages_xanmod_latest.openrazer (linuxKernel.packages.linux_xanmod_latest.openrazer, linuxPackages_xanmod_stable.openrazer)
- linuxPackages_zen.openrazer (linuxKernel.packages.linux_zen.openrazer)
- openrazer-daemon (python313Packages.openrazer-daemon)
- openrazer-daemon.dist (python313Packages.openrazer-daemon.dist)
- openrazer-daemon.man (python313Packages.openrazer-daemon.man)
- polychromatic
- python313Packages.openrazer
- python313Packages.openrazer.dist
- python314Packages.openrazer
- python314Packages.openrazer-daemon
- python314Packages.openrazer-daemon.dist
- python314Packages.openrazer-daemon.man
- python314Packages.openrazer.dist
- razer-cli
- razer-cli.dist

---
### `aarch64-linux`

  :white_check_mark: 21 packages built:

- linuxKernel.packages.linux_5_10.openrazer
- linuxKernel.packages.linux_5_15.openrazer
- linuxKernel.packages.linux_6_1.openrazer
- linuxKernel.packages.linux_6_12.openrazer
- linuxKernel.packages.linux_hardened.openrazer (linuxKernel.packages.linux_6_12_hardened.openrazer)
- linuxPackages.openrazer (linuxKernel.packages.linux_6_18.openrazer)
- linuxPackages_latest.openrazer (linuxKernel.packages.linux_6_19.openrazer)
- linuxKernel.packages.linux_6_6.openrazer
- openrazer-daemon (python313Packages.openrazer-daemon)
- openrazer-daemon.dist (python313Packages.openrazer-daemon.dist)
- openrazer-daemon.man (python313Packages.openrazer-daemon.man)
- polychromatic
- python313Packages.openrazer
- python313Packages.openrazer.dist
- python314Packages.openrazer
- python314Packages.openrazer-daemon
- python314Packages.openrazer-daemon.dist
- python314Packages.openrazer-daemon.man
- python314Packages.openrazer.dist
- razer-cli
- razer-cli.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
