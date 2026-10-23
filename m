From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.timg: 1.1.6 -> 1.2.0
Date: Fri, 23 Oct 2026 14:47:12 +0000
Message-ID: <548040.c6367623500@nixpkgs.nixlore.dev>
In-Reply-To: <548040@nixpkgs.nixlore.dev>
References: <548040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548040#issuecomment-6367623500
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 548040`
Commit: [`42df73013feb18e5f07c8e390111ceb1a749b739`](https://github.com/NixOS/nixpkgs/commit/42df73013feb18e5f07c8e390111ceb1a749b739) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42df73013feb18e5f07c8e390111ceb1a749b739..pull/548040/head))
Merge: [`3af32d7ddb75f90d75998d7f85817115df7baddc`](https://github.com/NixOS/nixpkgs/commit/3af32d7ddb75f90d75998d7f85817115df7baddc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39968989032/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v7vldapqc7zd2nhpdlafblj6mbgjg26p-python3.13-timg-1.2.0-dist \
  /nix/store/hzk4ma2j5r22akgqz33zd8vglkjd73l9-python3.13-timg-1.2.0 \
  /nix/store/mzyd6k9v01pncck99zvqsx7nzg7yj2rv-python3.14-timg-1.2.0 \
  /nix/store/ac2qmsyls9872ck6ma0abrbvv63rv92r-python3.14-timg-1.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s4kasqvvjzf06r5bjyjn58ig2vdyfaj4-python3.13-timg-1.2.0-dist \
  /nix/store/ifrmk1s7ghi6s5nlk2h4l5sza4n1mx7r-python3.14-timg-1.2.0-dist \
  /nix/store/q3wf9chw7r7cn2mzgrwrmy7n1g9grh19-python3.13-timg-1.2.0 \
  /nix/store/cwy98crmmbzgvy1cp0hcqilw3ys1pxzl-python3.14-timg-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/57k16z56nf2i5z6scpc5nn4wa4m6w672-python3.14-timg-1.2.0 \
  /nix/store/g30q1diznsvcajs3nz8gl308xj2fh6v2-python3.13-timg-1.2.0-dist \
  /nix/store/w93zkh0218afjbrj156z851f8rwvnbjn-python3.13-timg-1.2.0 \
  /nix/store/xc71d15pfrkllwq751ps9vk3bdwqplvh-python3.14-timg-1.2.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.euporie

  :white_check_mark: 2 packages built:

- python314Packages.timg
- python313Packages.timg

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.euporie

  :white_check_mark: 2 packages built:

- python314Packages.timg
- python313Packages.timg

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python313Packages.euporie

  :white_check_mark: 2 packages built:

- python313Packages.timg
- python314Packages.timg
