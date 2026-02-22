From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.zope-security: fix build
Date: Sun, 22 Feb 2026 20:50:07 +0000
Message-ID: <493127.c3941684082@nixpkgs.nixlore.dev>
In-Reply-To: <493127@nixpkgs.nixlore.dev>
References: <493127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493127#issuecomment-3941684082
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493127`
Commit: [`bba32d442b7f52d2e690d1abb2abdeea6bdcb31e`](https://github.com/NixOS/nixpkgs/commit/bba32d442b7f52d2e690d1abb2abdeea6bdcb31e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bba32d442b7f52d2e690d1abb2abdeea6bdcb31e..pull/493127/head))
Merge: [`e67535fd1f03c5d01409da2f9ef73937ee4a9adf`](https://github.com/NixOS/nixpkgs/commit/e67535fd1f03c5d01409da2f9ef73937ee4a9adf)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22284899189

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493127-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c7vkcv1vf36cxckkr14kcakfa5983m02-python3.13-zope-security-8.3 \
  /nix/store/l3cjbnjc4szr9w0xqw6xkf4f0ax3kjxn-python3.13-zope-security-8.3-dist \
  /nix/store/faqgjisrbqy9jpddnwj0yfa1vsl0qsn5-python3.13-zope-size-6.0 \
  /nix/store/gy9rdgsf9d3lxmh2iyrvavz9y6p07mpk-python3.13-zope-size-6.0-dist \
  /nix/store/q7wiskl3diyrwksn260v4wl648zvmzrp-python3.14-zope-security-8.3 \
  /nix/store/j2yqzl4wfxiq0pbxfr75br41437lllmn-python3.14-zope-security-8.3-dist \
  /nix/store/h1j8iyapy8chqw0kybiqmqz4z72r9ykj-python3.14-zope-size-6.0 \
  /nix/store/wknlan5rsfb9y877yr5rifzf08p5hk0b-python3.14-zope-size-6.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493127-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sddg177vk6x2lygm07nl235bs6w614ff-python3.13-zope-security-8.3 \
  /nix/store/l4j2sdmznd0ma2zk5i684dxfkry08zzh-python3.13-zope-security-8.3-dist \
  /nix/store/cj1gl7p6j44fz3pwmpchlvq53yvhvxdh-python3.13-zope-size-6.0 \
  /nix/store/7fbw1ghl566d18knifb602wc99vqc9mj-python3.13-zope-size-6.0-dist \
  /nix/store/mify6w93wn7bh1d3i679xld5c7rqzy1s-python3.14-zope-security-8.3 \
  /nix/store/9q6iicswn79q5kp0b9h8kfv9qaa0xygr-python3.14-zope-security-8.3-dist \
  /nix/store/h5vbycf97qcwlip914347klcq94pmhch-python3.14-zope-size-6.0 \
  /nix/store/881ga5dgp7a1sm46mxw1hi5siaqb3kcs-python3.14-zope-size-6.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493127-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/227j5n3nj29zswixc368c62x67rfyqch-python3.13-zope-security-8.3 \
  /nix/store/5hq9np8h1zn0acfpv9cnl6n080ac5rf8-python3.13-zope-security-8.3-dist \
  /nix/store/qq9dh1pqxb06gx0aw3dmiqdpxn7m61np-python3.13-zope-size-6.0 \
  /nix/store/pv4fhp0lsp1jj97n4zn3gpyi6yazkxdx-python3.13-zope-size-6.0-dist \
  /nix/store/s3gv00cmr4shb8prbsafma7v4s8qx46w-python3.14-zope-security-8.3 \
  /nix/store/dw6q7zw2459vdbkq6a9s84ag78i3q50j-python3.14-zope-security-8.3-dist \
  /nix/store/1ilxmkh0g30xmfqah30p0r9ylm7f0104-python3.14-zope-size-6.0 \
  /nix/store/gccri59h80yvm4z4cw1zmlsiw7jxb4af-python3.14-zope-size-6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493127-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i15w8l97rd0crj105mr9zbib3f4hwlmh-python3.13-zope-security-8.3 \
  /nix/store/6qd60s07vdks437gnpjxvwwcl5i2n4hs-python3.13-zope-security-8.3-dist \
  /nix/store/j8h7ans52cap078zfkpvm0b5sz58sp2d-python3.13-zope-size-6.0 \
  /nix/store/aziaq1fkdwaplynw9nr8z3dxbgqbibm4-python3.13-zope-size-6.0-dist \
  /nix/store/p2x23dq1051mvmc1hg8ah4kvb3ssyxm4-python3.14-zope-security-8.3 \
  /nix/store/857hn9rik3k0pfpxqqxnmyn39c94yadb-python3.14-zope-security-8.3-dist \
  /nix/store/30w57qpaivzp7r5kj3qihmixxqhyhnpm-python3.14-zope-size-6.0 \
  /nix/store/yp3vf2w5i040figggcxa9ksywyajnnw1-python3.14-zope-size-6.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.zope-security
- python313Packages.zope-security.dist
- python313Packages.zope-size
- python313Packages.zope-size.dist
- python314Packages.zope-security
- python314Packages.zope-security.dist
- python314Packages.zope-size
- python314Packages.zope-size.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.zope-security
- python313Packages.zope-security.dist
- python313Packages.zope-size
- python313Packages.zope-size.dist
- python314Packages.zope-security
- python314Packages.zope-security.dist
- python314Packages.zope-size
- python314Packages.zope-size.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.zope-security
- python313Packages.zope-security.dist
- python313Packages.zope-size
- python313Packages.zope-size.dist
- python314Packages.zope-security
- python314Packages.zope-security.dist
- python314Packages.zope-size
- python314Packages.zope-size.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.zope-security
- python313Packages.zope-security.dist
- python313Packages.zope-size
- python313Packages.zope-size.dist
- python314Packages.zope-security
- python314Packages.zope-security.dist
- python314Packages.zope-size
- python314Packages.zope-size.dist
