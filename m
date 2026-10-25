From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.certomancer: 0.14.0 -> 0.16.0
Date: Sun, 25 Oct 2026 05:36:44 +0000
Message-ID: <542847.c6393984722@nixpkgs.nixlore.dev>
In-Reply-To: <542847@nixpkgs.nixlore.dev>
References: <542847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542847#issuecomment-6393984722
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 542847 --eval local`
Commit: [`d2efad85cff4ed8741e37e655cad1ea419efe16f`](https://github.com/NixOS/nixpkgs/commit/d2efad85cff4ed8741e37e655cad1ea419efe16f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2efad85cff4ed8741e37e655cad1ea419efe16f..pull/542847/head))
Merge: [`d2aa9e7945d30fe249f3774be13023e786d850a3`](https://github.com/NixOS/nixpkgs/commit/d2aa9e7945d30fe249f3774be13023e786d850a3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40162222582/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/18zq35nf2l08pbzfbhl6kq03mraxhp99-python3.13-pyhanko-0.36.2-dist \
  /nix/store/yyj9mps6zibdag71wgj85cpyn38767z6-python3.13-certomancer-0.16.0 \
  /nix/store/vvbga2qxhwnzvj7638ngd5kc0mprwn6z-pyhanko-cli-0.4.2 \
  /nix/store/a35vx5zagkvvaw3pps6phzglc01hhyyr-python3.14-pyhanko-0.36.2-dist \
  /nix/store/60kf1gh5dzwfigyb8kwxgzh54rrwgzkv-python3.14-xhtml2pdf-0.2.17-dist \
  /nix/store/53w8gwj58vib5rdhmvvn9is70vngyshn-python3.14-certomancer-0.16.0-dist \
  /nix/store/p34m4lyh687h4hr03q4vsw8gaxjxqrxm-maigret-0.6.6-dist \
  /nix/store/lay7fddpg3dfipbx2y2zgajmxisr5bsz-python3.13-pyhanko-0.36.2 \
  /nix/store/sx83kx0ki136amqblya8w97y9gmqwbap-maigret-0.6.6 \
  /nix/store/2q9zwglb1zpzlwxfmdg11blz2afqgmw6-python3.14-xhtml2pdf-0.2.17 \
  /nix/store/4710aszabwj68arf9nhdb3fhg1w6hqf9-python3.14-pyhanko-0.36.2 \
  /nix/store/h0blilx41wj6ccqpdysxzm1zgmql3xz9-python3.13-xhtml2pdf-0.2.17 \
  /nix/store/mx52aq471b5y6b3l0ymm3m58mhx7zw4b-pyhanko-cli-0.4.2-dist \
  /nix/store/22gcm2gc7vi006ah2lg8capsnfm6zwak-python3.14-certomancer-0.16.0 \
  /nix/store/24ln3xhfbvkl001jyjgywn47n44q5al9-python3.13-certomancer-0.16.0-dist \
  /nix/store/jcz4207bblanwy5pid32lmscgj6p95gp-python3.13-xhtml2pdf-0.2.17-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lhqaxlmp71z81wjkczswbfvn878l727f-maigret-0.6.6-dist \
  /nix/store/6k6h97fz79q0vl6n99in3m3cqsb0h79y-python3.13-xhtml2pdf-0.2.17 \
  /nix/store/n96mcwxvvyxjlnbnllhgr0m9v3r2x1vg-python3.14-xhtml2pdf-0.2.17-dist \
  /nix/store/7jjr9gp5x6n66qvcmz5z17f8cp4r68lp-python3.13-xhtml2pdf-0.2.17-dist \
  /nix/store/839fv48ffgxxcx6zadfmidsmbk69nma7-python3.14-pyhanko-0.36.2-dist \
  /nix/store/6q48kmrz47ss9fvbpf5iazri7vnxn81w-maigret-0.6.6 \
  /nix/store/cvp2w4437siapk3ddsdfkrv0g43wirr9-python3.13-pyhanko-0.36.2-dist \
  /nix/store/cb9lw8fwv0ybcpma43s8hm7iia1pl5br-python3.13-pyhanko-0.36.2 \
  /nix/store/5a3aazv6wga72xv2q70rfrpq9lfn84na-python3.14-certomancer-0.16.0 \
  /nix/store/ki3i0arxniqdp5k4r4qrrmf41z02i2cm-python3.14-certomancer-0.16.0-dist \
  /nix/store/33399rvlhqawpahp7k7208h16yx4f782-python3.14-xhtml2pdf-0.2.17 \
  /nix/store/891wqnlyw93s5l0yr3skz8qxcf73gp5c-python3.13-certomancer-0.16.0-dist \
  /nix/store/b5glhpcgajamdlg9ra2yd22mzhya01y7-python3.13-certomancer-0.16.0 \
  /nix/store/00kznq1g9sspjifp0c200ydaa9scvb0y-python3.14-pyhanko-0.36.2 \
  /nix/store/gvg0w4blsi0hm35gwfsx9fhw1kfh0i8x-pyhanko-cli-0.4.2 \
  /nix/store/a9mkfsgds94sqyg2dzrqq6fa97sdf2jz-pyhanko-cli-0.4.2-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- sasview

  :white_check_mark: 8 packages built:

- python313Packages.certomancer
- python313Packages.pyhanko
- pyhanko-cli
- python314Packages.certomancer
- python314Packages.pyhanko
- python313Packages.xhtml2pdf
- python314Packages.xhtml2pdf
- maigret

---
### `aarch64-linux`

  :x: 1 package failed to build:

- sasview

  :white_check_mark: 8 packages built:

- python313Packages.certomancer
- pyhanko-cli
- python313Packages.pyhanko
- python314Packages.certomancer
- python314Packages.pyhanko
- python314Packages.xhtml2pdf
- python313Packages.xhtml2pdf
- maigret

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 7 packages marked as broken and skipped:

- maigret
- pyhanko-cli
- python313Packages.pyhanko
- python313Packages.xhtml2pdf
- python314Packages.pyhanko
- python314Packages.xhtml2pdf
- sasview

  :x: 2 packages failed to build:

- python313Packages.certomancer
- python314Packages.certomancer
