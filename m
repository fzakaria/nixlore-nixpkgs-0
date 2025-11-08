From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ratarmountcore: 1.1.2 -> 1.2.0; ratarmount: 1.1.2 -> 1.2.0
Date: Sat, 08 Nov 2025 07:21:08 +0000
Message-ID: <459393.c3506097838@nixpkgs.nixlore.dev>
In-Reply-To: <459393@nixpkgs.nixlore.dev>
References: <459393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459393#issuecomment-3506097838
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459393`
Commit: [`b2c8bf9101fde4d3c4b0d3a95d7536b2fc653a9f`](https://github.com/NixOS/nixpkgs/commit/b2c8bf9101fde4d3c4b0d3a95d7536b2fc653a9f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2c8bf9101fde4d3c4b0d3a95d7536b2fc653a9f..pull/459393/head))
Merge: [`fc04afe99904f32c099b95e4f4b56a7429fcfcfa`](https://github.com/NixOS/nixpkgs/commit/fc04afe99904f32c099b95e4f4b56a7429fcfcfa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19189601580

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459393-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rwhsasg4xz64j2250dik5gnsmyga8sgn-python3.12-mfusepy-3.0.0 \
  /nix/store/ypshxi2v48054vzpyzlm229p9rpmj3df-python3.12-mfusepy-3.0.0-dist \
  /nix/store/isll24z4z7gk1bfh0mjbj5yr4w9fnqrx-python3.12-ratarmount-1.2.0 \
  /nix/store/ihwdzb6v3w21c3qsmgzxshazhxrwms1q-python3.12-ratarmount-1.2.0-dist \
  /nix/store/1kbxq8f362z92b2r4i87pmlx745icbxn-python3.12-ratarmountcore-1.2.0 \
  /nix/store/v4wl3fr0am1kxqs7dkp2kqxgh92swqk9-python3.12-ratarmountcore-1.2.0-dist \
  /nix/store/pz241fy5aafz9lm5mh36s9cymlcqgyp2-python3.13-mfusepy-3.0.0 \
  /nix/store/ckm9zijnw6p2hkar9q866g3511na7h4n-python3.13-mfusepy-3.0.0-dist \
  /nix/store/s0x8qmvaiaqv2zh1gfnzaa6fmbvk31w1-python3.13-ratarmountcore-1.2.0 \
  /nix/store/g3wj98snsxzla05kswp2f1ylm9jpkkxm-python3.13-ratarmountcore-1.2.0-dist \
  /nix/store/09xxdriwlccj0xhh8zyyka5nfsk95v67-python3.13-ratarmount-1.2.0 \
  /nix/store/npkbaqjj29x4f1b6kcwj1zmkys4z8m26-python3.13-ratarmount-1.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459393-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wcfi7nmdb7piqqah2j80081bibd48ya3-python3.12-mfusepy-3.0.0 \
  /nix/store/x8gxqmw0f1p87vfcfcz89z7x7p66j8vb-python3.12-mfusepy-3.0.0-dist \
  /nix/store/pqvihrsyc9w0wb7isndrps69jqs0yis7-python3.12-ratarmount-1.2.0 \
  /nix/store/0zscrsw6cr5r95im3h0xy6cdw04a8pdn-python3.12-ratarmount-1.2.0-dist \
  /nix/store/bphlgb3zb0i0pwknmls9yc9kxlgi9fni-python3.12-ratarmountcore-1.2.0 \
  /nix/store/b05f5y6fwjkn1h2v02cnpchnkf0jcrp1-python3.12-ratarmountcore-1.2.0-dist \
  /nix/store/if5ni78fqp0gfmk188ivzkvv3qkpb76w-python3.13-mfusepy-3.0.0 \
  /nix/store/7k91k0vw5j32nxziipvlfhf7fhnhd1ww-python3.13-mfusepy-3.0.0-dist \
  /nix/store/1w52zh0x30hrxxa4h25i29rj6wlk6bhv-python3.13-ratarmountcore-1.2.0 \
  /nix/store/c5ajvhry7ggf6nyhiwbydhmmx55i67ny-python3.13-ratarmountcore-1.2.0-dist \
  /nix/store/wzbxb91kzzi68xrmmfk1zc9cayiaf20a-python3.13-ratarmount-1.2.0 \
  /nix/store/c2bf5h1pf558v6ricv2lfb925fz8ysnf-python3.13-ratarmount-1.2.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459393-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pap8qibhgxwq5p76sad7qh3m5khvaz6a-python3.12-ratarmountcore-1.2.0 \
  /nix/store/ydkl20441za9j5mm9r50yjq11jj6cf8s-python3.12-ratarmountcore-1.2.0-dist \
  /nix/store/7p02930zmc6vfxcjz7yl8g5qjmckx32p-python3.13-ratarmountcore-1.2.0 \
  /nix/store/v4qyyilx920m9s3hbdcjviir7d06r12d-python3.13-ratarmountcore-1.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459393-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2q4zx7b2yjacadndjr0qk1f64yd14qhh-python3.12-ratarmountcore-1.2.0 \
  /nix/store/z1smd4c85xbk5ir9mdrgc4x1f53ac9cs-python3.12-ratarmountcore-1.2.0-dist \
  /nix/store/llvrm2c0gdibrnln0h8xhp9jlxc6zxj3-python3.13-ratarmountcore-1.2.0 \
  /nix/store/mj90nzb4scwcps2v2qw9p3f628sbbzhd-python3.13-ratarmountcore-1.2.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- python312Packages.mfusepy
- python312Packages.mfusepy.dist
- python312Packages.ratarmount
- python312Packages.ratarmount.dist
- python312Packages.ratarmountcore
- python312Packages.ratarmountcore.dist
- python313Packages.mfusepy
- python313Packages.mfusepy.dist
- ratarmount (python313Packages.ratarmount)
- ratarmount.dist (python313Packages.ratarmount.dist)
- python313Packages.ratarmountcore
- python313Packages.ratarmountcore.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- python312Packages.mfusepy
- python312Packages.mfusepy.dist
- python312Packages.ratarmount
- python312Packages.ratarmount.dist
- python312Packages.ratarmountcore
- python312Packages.ratarmountcore.dist
- python313Packages.mfusepy
- python313Packages.mfusepy.dist
- ratarmount (python313Packages.ratarmount)
- ratarmount.dist (python313Packages.ratarmount.dist)
- python313Packages.ratarmountcore
- python313Packages.ratarmountcore.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.ratarmountcore
- python312Packages.ratarmountcore.dist
- python313Packages.ratarmountcore
- python313Packages.ratarmountcore.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.ratarmountcore
- python312Packages.ratarmountcore.dist
- python313Packages.ratarmountcore
- python313Packages.ratarmountcore.dist
