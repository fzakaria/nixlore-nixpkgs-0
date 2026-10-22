From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slepc4py: 3.25.1 -> 3.25.2
Date: Thu, 22 Oct 2026 11:22:21 +0000
Message-ID: <565686.c6339518441@nixpkgs.nixlore.dev>
In-Reply-To: <565686@nixpkgs.nixlore.dev>
References: <565686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565686#issuecomment-6339518441
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565686`
Commit: [`04228b50fd0067b409d72908a814cf1cbec74315`](https://github.com/NixOS/nixpkgs/commit/04228b50fd0067b409d72908a814cf1cbec74315) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04228b50fd0067b409d72908a814cf1cbec74315..pull/565686/head))
Merge: [`44ea6827827275c6b267a65c875b4c5150d9690d`](https://github.com/NixOS/nixpkgs/commit/44ea6827827275c6b267a65c875b4c5150d9690d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39764367697/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c4smj1vvgndsm1zzr19cm5b3nz8pryp2-dolfinx-0.11.0.post0 \
  /nix/store/j0wdb81gf5knxhg9a1rqyghazdck48kf-slepc-3.25.2 \
  /nix/store/aw5lvpsrsp18gj29jlrsakn591924sph-python3.13-fenics-dolfinx-0.11.0.post0 \
  /nix/store/n727p627bg0zd22l45agad93gvnq3ami-slepc-3.25.2 \
  /nix/store/hzs8a641ji9wl24667s5n5anh091rs5g-python3.13-fenics-dolfinx-0.11.0.post0-dist \
  /nix/store/9rriyh198lwn9wfxkvqvq1ss30nipcxp-python3.14-fenics-dolfinx-0.11.0.post0-dist \
  /nix/store/4npa2c81p9v1sdd3f1j8m41zzp2rawm5-python3.14-fenics-dolfinx-0.11.0.post0 \
  /nix/store/abm1lqf6kj7qn7lx9lp0idpnazp3yq38-slepc-3.25.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/372qd9d23mrrvmznc8pk4yavy9mxvrpa-python3.14-fenics-dolfinx-0.11.0.post0 \
  /nix/store/z8fc0w16hgdx10c17vmd3i7zf3ai8kdg-python3.13-fenics-dolfinx-0.11.0.post0 \
  /nix/store/frb3ixwfidvy7p29g000qhi17h1xp2px-python3.13-fenics-dolfinx-0.11.0.post0-dist \
  /nix/store/xr1f57snrfnnv0sc5ynwdxw26v93c9fv-slepc-3.25.2 \
  /nix/store/19gqng67mbvc6vjm58dbsk6mwrncp1gz-python3.14-fenics-dolfinx-0.11.0.post0-dist \
  /nix/store/j9vvs730bkglvw654yaw6sjhxd1whhf8-dolfinx-0.11.0.post0 \
  /nix/store/8113nswjkk489cr7d4y2kxwggjm10c1i-slepc-3.25.2 \
  /nix/store/qyfz2cg8lrkzvycbg05gh2vbzsd3hxfh-slepc-3.25.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kjfg760llzqnv216fmpdcaj5kjqqm0ax-python3.14-fenics-dolfinx-0.11.0.post0 \
  /nix/store/qnydfi1ks5z5l0148g2r8nh45y832sm5-python3.13-fenics-dolfinx-0.11.0.post0 \
  /nix/store/garj6rb6wd038sj85q1svs746nddp28z-dolfinx-0.11.0.post0 \
  /nix/store/hgvndxa2sr2jbyc38yga3skggqkv1mp4-slepc-3.25.2 \
  /nix/store/n9dviwlkv1gbrgfnbagiqkg1ybm6nda3-python3.13-fenics-dolfinx-0.11.0.post0-dist \
  /nix/store/q52qfzfnlil43jdgy46vib835jwb9cpm-python3.14-fenics-dolfinx-0.11.0.post0-dist \
  /nix/store/nd9z7nxqh98ck0crs0kfck10g11sph16-slepc-3.25.2 \
  /nix/store/n7i3wrwdr50is0i1bjgp205r2hl2lrws-slepc-3.25.2
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.slepc4py
- python314Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx
- python314Packages.slepc4py
- slepc
- dolfinx

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.slepc4py
- python313Packages.fenics-dolfinx
- python314Packages.slepc4py
- slepc
- python314Packages.fenics-dolfinx
- dolfinx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- dolfinx
- python313Packages.fenics-dolfinx
- python313Packages.slepc4py
- python314Packages.fenics-dolfinx
- python314Packages.slepc4py
- slepc
