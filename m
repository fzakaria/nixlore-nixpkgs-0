From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn-berry: 4.14.1 -> 4.18.0
Date: Thu, 27 Aug 2026 18:05:08 +0000
Message-ID: <555729.c5443218736@nixpkgs.nixlore.dev>
In-Reply-To: <555729@nixpkgs.nixlore.dev>
References: <555729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5443218736
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# ⚠️ The build failures are also present on latest unstable

actual-server - https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33098429235
anki - https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33083022085/job/98555060676
gitbeaker-cli - https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33054645174/job/98458281721
## :x: `nixpkgs-review` result for [#555729](https://github.com/NixOS/nixpkgs/pull/555729)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 555729 -p gitbeaker-cli -p actual-server -p anki`
Commit: [`d6b70ff65c3f2f51606bec61e0e6cbd62562ba49`](https://github.com/NixOS/nixpkgs/commit/d6b70ff65c3f2f51606bec61e0e6cbd62562ba49) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6b70ff65c3f2f51606bec61e0e6cbd62562ba49..pull/555729/head))
Merge: [`ccdeb8e28589c77862e6cfd0b0be6de8032766e1`](https://github.com/NixOS/nixpkgs/commit/ccdeb8e28589c77862e6cfd0b0be6de8032766e1)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33145120201/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/ag4ic1z8inyjv0462xxm72wgj8lidvwn-gitbeaker-cli-43.8.0 \
  /nix/store/maxx50yd6mffn77l7imyg5n5m8cq61g3-anki-26.08-lib \
  /nix/store/04qpagkk6b5npwvlfrlqh7v16nx760f9-anki-26.08-doc \
  /nix/store/n0nqkgif8mpl9mbk2k5vldw988jc507s-anki-26.08 \
  /nix/store/10d910cx880dpx9ng6ydxay4fnqf0i96-anki-26.08-man \
  /nix/store/cmd3cxvdls0abfijjrg95mclawcp8vr3-actual-server-26.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/fdcqxv84hn7k2d447595848504vph5wz-anki-26.08 \
  /nix/store/748q0vzmzs5s1bm77nahpqc3vhaqlb6p-anki-26.08-doc \
  /nix/store/wpbikfkq2j2a17av4c1w3sgc0hrbsl4s-actual-server-26.8.1 \
  /nix/store/613nndwzp3qmsqimgr7cbs08hq3v2s91-anki-26.08-man \
  /nix/store/zl8n5p1rzkbvd8n1x871qsd0xy8xa2dd-anki-26.08-lib
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/g49psxhcz8p192ziif2jl45f8hcammcg-gitbeaker-cli-43.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- actual-server
- anki
- gitbeaker-cli

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gitbeaker-cli

  :white_check_mark: 2 packages built:

- actual-server
- anki

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- actual-server
- anki

  :white_check_mark: 1 package built:

- gitbeaker-cli
