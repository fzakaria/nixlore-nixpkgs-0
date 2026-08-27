From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn-berry: 4.14.1 -> 4.18.0
Date: Thu, 27 Aug 2026 18:20:11 +0000
Message-ID: <555729.c5443409094@nixpkgs.nixlore.dev>
In-Reply-To: <555729@nixpkgs.nixlore.dev>
References: <555729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5443409094
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# ⚠️ Electron takes too long to build so I confirmed those derivations build fine on Linux with the cached version in a separate branch

affine - https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33062788761
joplin-desktop - https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33062730441
r2modman - https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33062764831
ytmdesktop - https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33062815570
## :white_check_mark: `nixpkgs-review` result for [#555729](https://github.com/NixOS/nixpkgs/pull/555729)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 555729 -p ytmdesktop -p affine -p joplin-desktop -p r2modman`
Commit: [`d6b70ff65c3f2f51606bec61e0e6cbd62562ba49`](https://github.com/NixOS/nixpkgs/commit/d6b70ff65c3f2f51606bec61e0e6cbd62562ba49) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6b70ff65c3f2f51606bec61e0e6cbd62562ba49..pull/555729/head))
Merge: [`ccdeb8e28589c77862e6cfd0b0be6de8032766e1`](https://github.com/NixOS/nixpkgs/commit/ccdeb8e28589c77862e6cfd0b0be6de8032766e1)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33145069183/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/98cbdk3hz2dkxbzaly60hpwx6fwj0pcs-ytmdesktop-2.0.11 \
  /nix/store/235aab5kqgjr2kcl0bii9mjn26qx7xby-affine-0.26.7 \
  /nix/store/xw3dsjfp64mnfw0v5124apdvfdviwgkc-joplin-desktop-3.6.16 \
  /nix/store/xaij0i2jx9x58i2v4d8v96lx4l1gxc0f-r2modman-3.2.18
```
---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- affine
- joplin-desktop
- r2modman
- ytmdesktop
