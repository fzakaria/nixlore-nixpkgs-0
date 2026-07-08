From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dpcontracts: fix tests
Date: Wed, 08 Jul 2026 14:24:30 +0000
Message-ID: <539321.c4915817733@nixpkgs.nixlore.dev>
In-Reply-To: <539321@nixpkgs.nixlore.dev>
References: <539321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539321#issuecomment-4915817733
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 539321`
Commit: [`2bb1c58eed9a6bccbcdef6ce2829ab2b46232856`](https://github.com/NixOS/nixpkgs/commit/2bb1c58eed9a6bccbcdef6ce2829ab2b46232856) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2bb1c58eed9a6bccbcdef6ce2829ab2b46232856..pull/539321/head))
Merge: [`bb806da3d061b7173a32677e080c9bcf0ebed2eb`](https://github.com/NixOS/nixpkgs/commit/bb806da3d061b7173a32677e080c9bcf0ebed2eb)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28949772516/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3fccc04m458fxs3dkcmxnnyws20hzdnc-python3.14-dpcontracts-0.6.0-unstable-2018-11-20-dist \
  /nix/store/d5j8vmf82pcz69yq83vckynkmp6hqi22-python3.13-pylddwrap-1.2.2-dist \
  /nix/store/rhd350dzrjdlx19y3abvfspz05mg4z3i-python3.13-dpcontracts-0.6.0-unstable-2018-11-20-dist \
  /nix/store/qfniq701hc8fkz44q7hj6bzgs6y52w3k-python3.13-pysfcgal-2.2.0-dist \
  /nix/store/2j8qyipn09vpk8397ggl3ib07ircw98v-python3.13-icontract-2.7.3 \
  /nix/store/1f9816q3rwh57nacdrd53i1p0dp42d3k-python3.14-icontract-2.7.3-dist \
  /nix/store/mfvrndhckzzpwg3vp8y5grwb5lzvh4pb-python3.14-dpcontracts-0.6.0-unstable-2018-11-20 \
  /nix/store/5x76spvpgq8w4147dhw0jf9niyggzi5s-python3.14-pysfcgal-2.2.0-dist \
  /nix/store/y1dh0923k2pca7k4as2jsk34ywwlhp99-python3.14-pylddwrap-1.2.2-dist \
  /nix/store/icai7vpqkg86kxj125msqxfacgmb6277-python3.14-icontract-2.7.3 \
  /nix/store/wfg48arg5az6f0m9a50y273ymhlm8kas-python3.14-pysfcgal-2.2.0 \
  /nix/store/29p08cw9c66zbl9k9wr3fm77n7jgjpbp-python3.13-icontract-2.7.3-dist \
  /nix/store/15m57a1rlr4vyryq5w9dn2xi9bckp3pf-python3.14-pylddwrap-1.2.2 \
  /nix/store/kjj3wpm4xjp12zzibs7j944sbj2di8nv-python3.13-dpcontracts-0.6.0-unstable-2018-11-20 \
  /nix/store/gy3y21idmk3pkmxx0gbfrjj6i47fllv8-python3.13-pylddwrap-1.2.2 \
  /nix/store/sssrr6mbqpm4005qv9gjhh4v5cz0axsb-python3.13-pysfcgal-2.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5h2fjc2l77wphsd8kxznd878p1fbq4fz-python3.14-dpcontracts-0.6.0-unstable-2018-11-20-dist \
  /nix/store/l246bss4n9w0dvkqzxbrl8sajxda6gwf-python3.14-icontract-2.7.3 \
  /nix/store/ab8515xandcpsri4da2w7sg2qggmk1h9-python3.14-icontract-2.7.3-dist \
  /nix/store/d6wq7mb997wqpax8z8bmza8a85xqan1a-python3.14-dpcontracts-0.6.0-unstable-2018-11-20 \
  /nix/store/1x4296bpy5ynyzqw2xhc6xr1hpi3qip8-python3.14-pysfcgal-2.2.0-dist \
  /nix/store/ddfk5gwcdyhspjrfbsdarp2racbnvaqn-python3.13-pysfcgal-2.2.0-dist \
  /nix/store/x5xlh48lpq3dxky7a89q42qvxz44ppkz-python3.13-icontract-2.7.3 \
  /nix/store/ks1mbq6a29ygpmyqv59qabqw4ba5686n-python3.14-pylddwrap-1.2.2 \
  /nix/store/7w6chm83qw62z8v9y0ilv8c87dm11spq-python3.14-pylddwrap-1.2.2-dist \
  /nix/store/xqaz7q08w6h782rr1zkzxyybpcz5sydk-python3.13-pysfcgal-2.2.0 \
  /nix/store/wi3gr2dfpivjlaghvw8dvyzkkmbfwrwc-python3.13-icontract-2.7.3-dist \
  /nix/store/n12lf2mvsg4kpkpr7df4saa2yc5nyn7l-python3.13-dpcontracts-0.6.0-unstable-2018-11-20-dist \
  /nix/store/g2b1ss2hy8wdsk3981k7gry4yspyk8j5-python3.13-dpcontracts-0.6.0-unstable-2018-11-20 \
  /nix/store/bkz88ym95nzm7x92f4kg2zxwd3kccyhv-python3.14-pysfcgal-2.2.0 \
  /nix/store/3y880d44lfh4v4zjiqkxb5gwf2wpnpc5-python3.13-pylddwrap-1.2.2-dist \
  /nix/store/1f7rjravmjaikl83zk8r7xrm4mvxss3w-python3.13-pylddwrap-1.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3w0gsv3kblvgfp7q1ak5qkghjgldmrj7-python3.13-icontract-2.7.3 \
  /nix/store/k2v9gisq35bj704jrg96zayayf2ym7h9-python3.13-dpcontracts-0.6.0-unstable-2018-11-20 \
  /nix/store/0sxjrr4gkk821nxxzlghvl2rdnmia7ag-python3.14-dpcontracts-0.6.0-unstable-2018-11-20 \
  /nix/store/7akffnqghwn3wc60vlsh3mdinjdbikqy-python3.13-pysfcgal-2.2.0 \
  /nix/store/g79kqnppaab4dhy75z63mpl09r14azmk-python3.14-icontract-2.7.3 \
  /nix/store/y9jxv9d6bilp3rzb91i1277lnj7hcca3-python3.13-dpcontracts-0.6.0-unstable-2018-11-20-dist \
  /nix/store/a8n1lkhs4c52fzmdz6y2k4crh6xc0pss-python3.13-icontract-2.7.3-dist \
  /nix/store/jirqpdnm77r4qrswab8q13l6fi5qz6fi-python3.14-icontract-2.7.3-dist \
  /nix/store/qmppv71yjz012l5hrm2p4sz2l5c4g34x-python3.14-dpcontracts-0.6.0-unstable-2018-11-20-dist \
  /nix/store/ps4khgy6xghh7q9ijmpcrgsvj33gk12g-python3.14-pysfcgal-2.2.0-dist \
  /nix/store/vihc28jsizx1mdw259rpqkzil90r8h2c-python3.13-pysfcgal-2.2.0-dist \
  /nix/store/ng0yzmdir56ahp8jj7nf8vkzqb8spq5c-python3.14-pysfcgal-2.2.0
```
---
### `x86_64-linux`
:white_check_mark: 8 packages built:

- python313Packages.dpcontracts
- python313Packages.icontract
- python313Packages.pylddwrap
- python313Packages.pysfcgal
- python314Packages.dpcontracts
- python314Packages.icontract
- python314Packages.pylddwrap
- python314Packages.pysfcgal

---
### `aarch64-linux`
:white_check_mark: 8 packages built:

- python313Packages.dpcontracts
- python313Packages.icontract
- python313Packages.pylddwrap
- python313Packages.pysfcgal
- python314Packages.dpcontracts
- python314Packages.icontract
- python314Packages.pylddwrap
- python314Packages.pysfcgal

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 6 packages built:

- python313Packages.dpcontracts
- python313Packages.icontract
- python313Packages.pysfcgal
- python314Packages.dpcontracts
- python314Packages.icontract
- python314Packages.pysfcgal
