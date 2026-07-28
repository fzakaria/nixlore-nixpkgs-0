From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: strip dynamic libraries
Date: Tue, 28 Jul 2026 22:40:25 +0000
Message-ID: <542871.c5110431280@nixpkgs.nixlore.dev>
In-Reply-To: <542871@nixpkgs.nixlore.dev>
References: <542871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542871#issuecomment-5110431280
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 542871`
Commit: [`458259eb198c1e12bdb94855a5f5432144babf03`](https://github.com/NixOS/nixpkgs/commit/458259eb198c1e12bdb94855a5f5432144babf03) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/458259eb198c1e12bdb94855a5f5432144babf03..pull/542871/head))
Merge: [`21a2c92039e1da3fb45c542d3ad691bdc858d836`](https://github.com/NixOS/nixpkgs/commit/21a2c92039e1da3fb45c542d3ad691bdc858d836)

Triggered by @aduh95 (14309773)
Logs: https://github.com/aduh95/nixpkgs-review-gha/actions/runs/30381843092/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nodejs-test.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nodejs-test.cachix.org-1:WvIzKH8IKBPG+VBNgA33RHVP11pL42HiqYSfvLYjwBc=
  ' \
  /nix/store/g7k60bl4zkhwj603q9w5amz8a8sllvl9-rstudio-2026.04.0+526-wrapper \
  /nix/store/yq78bw6f93zqbsfsa8jb80zwpmfa00hv-rstudio-2026.04.0+526 \
  /nix/store/459pzn41b8yfiljfkdinkvx67rz4r4qb-python3.13-rpy2-3.6.7-dist \
  /nix/store/kmbgld6f52cn480527ibc0i5mivycmj2-python3.14-cnvkit-0.9.13 \
  /nix/store/p9xkkdwxzyc4kzvnsmskmsfclrwrjhvv-resorter-0-unstable-2023-07-14 \
  /nix/store/mqswsls4ca4s331452iwddix6dqm6ps8-python3.14-rpy2-3.6.7 \
  /nix/store/sb8577z43641pqwnc4735bz5awpvh4i5-python3.14-rchitect-0.4.10-dist \
  /nix/store/z0n1x1xqw1a38kfmbmkgrc13fkxg97s2-pyspread-2.4.5 \
  /nix/store/m58v6i9kva1ycs6gi2v80vbya1aijdp5-python3.14-rpy2-3.6.7-dist \
  /nix/store/zq1871rf6zv7cqnx9ad0y39p2pfbjicr-python3.14-cnvkit-0.9.13-dist \
  /nix/store/i3dnjs8k80b2nmp2xhg7idbgvq5jiha1-python3.13-cnvkit-0.9.13-dist \
  /nix/store/ggxjgrdbp4r43jk9igr78wpldhr8ivd5-macaulay2-1.26.06 \
  /nix/store/zpk30wa7ck46d4f6axxl7zrfb66vqznq-spip-0-unstable-2023-04-19 \
  /nix/store/r42m51x08dg3rsavlwjvhwknqv3dxm9f-python3.14-rpy2-rinterface-3.6.6 \
  /nix/store/n0prhwwqzpnzlxvn20bayfcbqys4lx74-pyspread-2.4.5-dist \
  /nix/store/n445s4gq7l9ikybvh0aghg9czr0dfczd-python3.13-rchitect-0.4.10 \
  /nix/store/nv5pvj6s2y5p8qcd0wmxz7vj4kq1kwxf-python3.13-rchitect-0.4.10-dist \
  /nix/store/2b224h3lq52sczsbhy2ra38g7gmfy56k-python3.13-rpy2-rinterface-3.6.6 \
  /nix/store/h9dph8p6dvszpijbyxialwc3pa6xkn9l-rstudio-2026.04.0+526 \
  /nix/store/bq017xy3mgs9jbb0f6ipzb0wxvr0z2ns-python3.13-rpy2-robjects-3.6.5-dist \
  /nix/store/llxl6z745z55jvk3lzl2790flx82081w-python3.13-rpy2-robjects-3.6.5 \
  /nix/store/mknxm91md478j9zhq13iscy9rn0iy3k4-radian-0.6.15-dist \
  /nix/store/30fxqdl0dycmil7vr51h8xa1fvbbwnbq-rstudio-2026.04.0+526-wrapper \
  /nix/store/7v3mp6lncz82anid0kkmyg6wpy9ws8h1-python3.14-rpy2-rinterface-3.6.6-dist \
  /nix/store/iaav06mahrki4y5541wqgg1fslf31zgg-python3.14-rpy2-robjects-3.6.5-dist \
  /nix/store/4yh3811qc5ar6h8f8w237f7v63msahwr-python3.13-cnvkit-0.9.13 \
  /nix/store/f3i3gvsiijnwii456ag7qsa4yxr1ap00-python3.13-rpy2-3.6.7 \
  /nix/store/4bzfjdkjwg1nmli3x3pp0npal1vciz7q-radian-0.6.15 \
  /nix/store/7rvywjgl6vk013g02pk5ck2iv0k3d5zd-python3.14-rchitect-0.4.10 \
  /nix/store/mngfv22z25mhl55l17fvwl16rplw6fkh-python3.13-rpy2-rinterface-3.6.6-dist \
  /nix/store/jnqa33m1wh4fgghdkhgkz5ysx97kbp2y-python3.14-rpy2-robjects-3.6.5 \
  /nix/store/91k5rh1cjq53scp3r33njqfcdr8q2r5r-quarto-1.9.37
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nodejs-test.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nodejs-test.cachix.org-1:WvIzKH8IKBPG+VBNgA33RHVP11pL42HiqYSfvLYjwBc=
  ' \
  /nix/store/2aj6vr3shd7sh9y8a2jlvi23lrcld15n-python3.13-cnvkit-0.9.13 \
  /nix/store/9mv3wp0smgjhqqqjzdni3v4qvr47b1fa-python3.13-rpy2-robjects-3.6.5 \
  /nix/store/vc6kwg1kmlagxfgq7828h1ibaps0famh-python3.13-rpy2-3.6.7 \
  /nix/store/2k5936g9h2ybqgvs6wm0g6z300fvzw7y-python3.13-rpy2-3.6.7-dist \
  /nix/store/ki0smnfv5jxj4nkmvrr2spb3ym4zswjc-macaulay2-1.26.06 \
  /nix/store/gm2dkvfch2nd76c58l4anxby2xmyxr9w-rstudio-2026.04.0+526-wrapper \
  /nix/store/6v2ychyrg57b7imaxqd31f2al7wsx5cf-pyspread-2.4.5 \
  /nix/store/lmnblax6f21zgs55x0l753qwbrawapvw-python3.14-rpy2-3.6.7-dist \
  /nix/store/p4sx4a0n9104xm9jp1k8xp07kfvays3a-python3.13-cnvkit-0.9.13-dist \
  /nix/store/cxp8fr4z4di4f63yy23y170v2z1i857j-python3.14-rpy2-rinterface-3.6.6 \
  /nix/store/iclxraf8b8cmj7h7drqjwi461izyc63c-rstudio-2026.04.0+526-wrapper \
  /nix/store/pi402zn7c4a04z0x40jczxp2v5hs1slr-python3.14-rchitect-0.4.10 \
  /nix/store/kq1dxkgrkvafs69bmwbmyyc5srwpgy37-rstudio-2026.04.0+526 \
  /nix/store/adzjdq55076dq2q01vy1fxgq0w58psfz-quarto-1.9.37 \
  /nix/store/z66razmkm3aivm7id7rrn5xs0gc74v79-python3.14-cnvkit-0.9.13 \
  /nix/store/1kqnm78lpnfgnk6ryx3mnvwdykv2n8hw-spip-0-unstable-2023-04-19 \
  /nix/store/r37ghzza5nav051xrhfsyqsx49fayyx4-python3.13-rchitect-0.4.10 \
  /nix/store/zgccx1z011v286rdhvni7sjcrb1z7x3p-resorter-0-unstable-2023-07-14 \
  /nix/store/4qnlxw1d6ky3xy57gjiaphanx4qkfcs8-python3.14-rpy2-robjects-3.6.5 \
  /nix/store/r45vqqi76rnk6adl14aqdxl9mz3w1qkx-radian-0.6.15 \
  /nix/store/6f86w4z6bhbzrl0gcqfwk9chhj84d9d5-python3.14-rpy2-rinterface-3.6.6-dist \
  /nix/store/426cvdwwz1mz444fkbhpkjjavkwv757s-python3.13-rpy2-rinterface-3.6.6-dist \
  /nix/store/76ja12ln6cix9j2hhy7jy7bf6rrbnx94-python3.14-rpy2-3.6.7 \
  /nix/store/s4pkj7pddl9jmi763c8x1q1majaawk7m-python3.13-rpy2-robjects-3.6.5-dist \
  /nix/store/hqqx7cml9566bs7pizn94ycrnr852cr1-python3.14-cnvkit-0.9.13-dist \
  /nix/store/h0qpar0ib81pv4lcram748m7jfzwpmqb-rstudio-2026.04.0+526 \
  /nix/store/ynsir08m02fk25qiwcgwq545naqsbcrn-python3.13-rchitect-0.4.10-dist \
  /nix/store/zmszlmv26fjlr1clx29cggqx5hwdgw5x-radian-0.6.15-dist \
  /nix/store/h1zjh96v3qais9y7wwlrwr8qk0fkindc-python3.14-rchitect-0.4.10-dist \
  /nix/store/mwz0v5c91warlwmbar1mmih7wxyqv4m0-python3.14-rpy2-robjects-3.6.5-dist \
  /nix/store/cvy2n4vyhiin902xibk990f15vyq62cg-python3.13-rpy2-rinterface-3.6.6 \
  /nix/store/d8xbk05myk76dmy8522wx1ijs88xbys5-pyspread-2.4.5-dist
```
---
### `x86_64-linux`
:x: 7 packages failed to build:

- git-unroll
- jasp-desktop
- python313Packages.otter-grader
- python314Packages.otter-grader
- sage
- sageWithDoc
- vscode-extensions.reditorsupport.r
:white_check_mark: 20 packages built:

- macaulay2
- pyspread
- python313Packages.cnvkit
- python313Packages.rchitect
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.cnvkit
- python314Packages.rchitect
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- quarto
- radian
- resorter
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- spip

---
### `aarch64-linux`
:x: 7 packages failed to build:

- git-unroll
- jasp-desktop
- python313Packages.otter-grader
- python314Packages.otter-grader
- sage
- sageWithDoc
- vscode-extensions.reditorsupport.r
:white_check_mark: 20 packages built:

- macaulay2
- pyspread
- python313Packages.cnvkit
- python313Packages.rchitect
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.cnvkit
- python314Packages.rchitect
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- quarto
- radian
- resorter
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- spip
