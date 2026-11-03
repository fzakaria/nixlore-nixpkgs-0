From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kestra: 2.0.0 -> 1.3.0
Date: Tue, 03 Nov 2026 04:39:04 +0000
Message-ID: <582222.c6595599237@nixpkgs.nixlore.dev>
In-Reply-To: <582222@nixpkgs.nixlore.dev>
References: <582222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582222#issuecomment-6595599237
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582222`
Commit: [`3bdcabe7d892a5f0e57ad16451f8387d3907c962`](https://github.com/NixOS/nixpkgs/commit/3bdcabe7d892a5f0e57ad16451f8387d3907c962) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3bdcabe7d892a5f0e57ad16451f8387d3907c962..pull/582222/head))
Merge: [`caa787da875a0294c7c017395bdfe8d9df116256`](https://github.com/NixOS/nixpkgs/commit/caa787da875a0294c7c017395bdfe8d9df116256)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41579142615/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jh9lrs8yx9akbid4wz0xs12q4vbnn453-python3.13-kestra-1.3.0-dist \
  /nix/store/4nrk0p1vrykwsg38g35x1sfay4glp3a0-python3.14-kestra-1.3.0 \
  /nix/store/60688bdpx3p94mljvdch5r0sjgp2l4rv-python3.13-kestra-1.3.0 \
  /nix/store/ycc5zcr452aq3ipcw2qn40dmwhlw3ira-python3.14-kestra-1.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jcl6hmvqsb1kvabr9w18fn0mhfcrd27k-python3.14-kestra-1.3.0 \
  /nix/store/r37xpnp8ppffdn5v5mxfhsff49sslhnx-python3.14-kestra-1.3.0-dist \
  /nix/store/hxb366h00dhffn4hyyfc96fhwd8548b0-python3.13-kestra-1.3.0 \
  /nix/store/vwvwq36xd6nmdx77gdg96v9b84fkbjsp-python3.13-kestra-1.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.kestra
- python314Packages.kestra

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.kestra
- python314Packages.kestra
