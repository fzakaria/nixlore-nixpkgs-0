From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rpy2-robjects: 3.6.5 -> 3.6.6
Date: Tue, 20 Oct 2026 06:43:20 +0000
Message-ID: <574972.c6285074813@nixpkgs.nixlore.dev>
In-Reply-To: <574972@nixpkgs.nixlore.dev>
References: <574972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574972#issuecomment-6285074813
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574972`
Commit: [`744893f2af453a9783441941b45b0d286016530a`](https://github.com/NixOS/nixpkgs/commit/744893f2af453a9783441941b45b0d286016530a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/744893f2af453a9783441941b45b0d286016530a..pull/574972/head))
Merge: [`b51692cce249eb64555dfa8a990b869d6610afaa`](https://github.com/NixOS/nixpkgs/commit/b51692cce249eb64555dfa8a990b869d6610afaa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39366495854/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/grzpn91g6pjw8nh9i3ax4gqw38pcpck0-python3.13-otter-grader-7.0.0-dist \
  /nix/store/iqjmhfgb1j0n11f6bxz5n311xz3r2jfa-python3.14-otter-grader-7.0.0 \
  /nix/store/msf5wngyig2laldfi9gad53r28w4q6ag-sage-10.9 \
  /nix/store/mvplb3nmikwynxcd8xp4q2ikbb6wxz1s-pyspread-2.4.5 \
  /nix/store/zn2kkz9yzx02ydfwzmdm94plsailhm5y-python3.14-rpy2-robjects-3.6.6-dist \
  /nix/store/smfpgdxc2ac563v6f39dwx54mb3s3qq8-python3.13-rpy2-robjects-3.6.6 \
  /nix/store/a4ilgxgqd576kvsln9zhqrp44ldga065-python3.13-rpy2-3.6.7-dist \
  /nix/store/c2ghx6ynz1mcm04gjnk62kncbm6bf5cn-python3.14-otter-grader-7.0.0-dist \
  /nix/store/xmqriw9jhrk6h6q8l4si1wvdc1n565kr-python3.14-rpy2-3.6.7 \
  /nix/store/bn42zvzk4qck14hp7zbjsnf94wff3mnd-python3.14-rpy2-3.6.7-dist \
  /nix/store/9122zw04zqn79l036zn22vc10q9c5rjj-python3.13-otter-grader-7.0.0 \
  /nix/store/rfv5wv77wc4dm50dk3kwjcr80jkb7px9-python3.13-rpy2-3.6.7 \
  /nix/store/0pcw84pxr2xrcvm86zk572z3hfwqjmia-pyspread-2.4.5-dist \
  /nix/store/9f3rwh09p31vav3fl4w78bdpzxszaa8c-python3.14-rpy2-robjects-3.6.6 \
  /nix/store/vg13hmk1mskagnhc70yj34mabsmkbdx5-sage-10.9 \
  /nix/store/r54ywfcjvd9pfwllq8n8hd29mswgha6a-python3.13-rpy2-robjects-3.6.6-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yy9ynjmm9v6ka9z4frypv22vlxql70rc-python3.14-rpy2-robjects-3.6.6 \
  /nix/store/y8h23zda7izsy665xyb173b5l4rh7g6k-python3.13-otter-grader-7.0.0 \
  /nix/store/kyrybz46zm8mzxs3g7r68fdpi2gxffrx-python3.13-rpy2-3.6.7-dist \
  /nix/store/vsqgwdq72hpv22pg3nqjj7rp389fljw0-python3.14-rpy2-3.6.7 \
  /nix/store/n2hr0wd7z98qhxxxh8811vcab9b5j6yv-python3.14-otter-grader-7.0.0 \
  /nix/store/yyw64r4slhgwn4xy02kqzkzki2xw7azz-python3.14-otter-grader-7.0.0-dist \
  /nix/store/m7avqsaqw4gcahcbfw9kycjrgv47mb59-sage-10.9 \
  /nix/store/6xxchfb2zbh47hywgs96b3fjxgzsx9fh-python3.14-rpy2-3.6.7-dist \
  /nix/store/8fiy6999v7aqbhay475fpzzqfz0rrq6w-pyspread-2.4.5 \
  /nix/store/np8l62aar7zklnrcr0dl45q69y2ws6jz-python3.13-rpy2-3.6.7 \
  /nix/store/g0800d9v9np8nk95lln7way2rwrh65ic-sage-10.9 \
  /nix/store/snpszsy75dw62g7bhbzcshpxmiyz368r-python3.13-rpy2-robjects-3.6.6 \
  /nix/store/fyml1jyylanyvxn7x2sx9a68kcjhgkzy-pyspread-2.4.5-dist \
  /nix/store/p7caa5gc85s077i80anlyi01wfyvq4ks-python3.13-rpy2-robjects-3.6.6-dist \
  /nix/store/74k1ciql4hq1yi1w7dadvpfdz8hfklgw-python3.13-otter-grader-7.0.0-dist \
  /nix/store/461mylnxzd07h9kq3cpxsayra4kybrm4-python3.14-rpy2-robjects-3.6.6-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6bmzvg81yifjv3wwfvgczx4dkmbp7w62-sage-10.9 \
  /nix/store/9mpwjj6fj4ydjdb0xcpcv8fnziz8750h-python3.14-rpy2-robjects-3.6.6 \
  /nix/store/sis9579zpm5ybm97b71r7bbf8l7nn8ps-python3.13-rpy2-robjects-3.6.6 \
  /nix/store/6i04n78jm84facgwjfr9a9fvybdd5c2b-python3.14-rpy2-3.6.7 \
  /nix/store/mqljf306wynhb8s0kwjab5f4h7z39v8b-python3.13-rpy2-robjects-3.6.6-dist \
  /nix/store/ld3cwgcs40jkbwjakb9c7k7cbg1s2n3i-python3.13-rpy2-3.6.7-dist \
  /nix/store/dz1k81s8f5mgqmdz0rps4fvnin3zm1i9-python3.13-otter-grader-7.0.0 \
  /nix/store/a8krn8f2s9xy7x542agn2i4k4ic9z3gj-python3.14-rpy2-robjects-3.6.6-dist \
  /nix/store/z82d3xkfaacy3gbq4h71yp0mil6xirwz-python3.14-otter-grader-7.0.0-dist \
  /nix/store/xql9h69pd7vxmbsbg8059vpb1a2rl59p-python3.13-otter-grader-7.0.0-dist \
  /nix/store/6r5am80k9fljqx0c3qzi3b7w4bfzsa98-python3.14-rpy2-3.6.7-dist \
  /nix/store/5qgskksxnljdnv0ng057abybawv4w7l2-python3.13-rpy2-3.6.7 \
  /nix/store/h2fpjxvly727lq7r1y0162iwng52j3kq-sage-10.9 \
  /nix/store/6bsq97scrg78da33sk6ss1rzpi7m17d0-python3.14-otter-grader-7.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.rpy2
- python313Packages.rpy2-robjects
- python314Packages.otter-grader
- python314Packages.rpy2
- python314Packages.rpy2-robjects
- pyspread
- sage
- sageWithDoc
- python313Packages.otter-grader

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.rpy2
- python313Packages.rpy2-robjects
- python314Packages.otter-grader
- python314Packages.rpy2
- python314Packages.rpy2-robjects
- python313Packages.otter-grader
- sage
- pyspread
- sageWithDoc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- python313Packages.otter-grader
- python313Packages.rpy2
- python313Packages.rpy2-robjects
- python314Packages.otter-grader
- python314Packages.rpy2
- python314Packages.rpy2-robjects
- sage
- sageWithDoc
