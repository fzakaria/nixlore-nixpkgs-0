From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn-berry: 4.14.1 -> 4.18.0
Date: Thu, 27 Aug 2026 18:57:55 +0000
Message-ID: <555729.c5443857626@nixpkgs.nixlore.dev>
In-Reply-To: <555729@nixpkgs.nixlore.dev>
References: <555729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5443857626
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#555729](https://github.com/NixOS/nixpkgs/pull/555729)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 555729 -p yarn-berry_3 -p yarn-berry_3.tests`
Commit: [`d6b70ff65c3f2f51606bec61e0e6cbd62562ba49`](https://github.com/NixOS/nixpkgs/commit/d6b70ff65c3f2f51606bec61e0e6cbd62562ba49) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6b70ff65c3f2f51606bec61e0e6cbd62562ba49..pull/555729/head))
Merge: [`ccdeb8e28589c77862e6cfd0b0be6de8032766e1`](https://github.com/NixOS/nixpkgs/commit/ccdeb8e28589c77862e6cfd0b0be6de8032766e1)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33145093721/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/6xhvsyh2pcipk2n5dmf9k9v6xd6rx9z4-yarn-lock-converter-0.0.2 \
  /nix/store/gm128r04ikmbcch0j8fqggjz166bblj9-svgo-4.0.1 \
  /nix/store/v90s2rj3rchq5a4awpqk157lhwmz2zjs-yarn-berry-3.8.7 \
  /nix/store/n3kd239i168gc39zp3jyc8s3bbv8y2jb-yarn-berry-3.8.7-test-version
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/zsf1hyah1s439213647z2qqax16m0bhl-yarn-lock-converter-0.0.2 \
  /nix/store/5xjik3b0xd76fkywbcvadb67d44l8r25-yarn-berry-3.8.7 \
  /nix/store/r3bnnkbxxbfj4ab2nja3ynnvrcr0gdh5-yarn-berry-3.8.7-test-version \
  /nix/store/r1fm0r7hvmbp0mfbs6g9h0hkyin4i3ai-svgo-4.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/qrf42w3qzczy7x986vxp8bd04cm6gp2n-yarn-berry-3.8.7-test-version \
  /nix/store/n9rrng4xx2941n1nm8vf93mxs1m1s3vx-yarn-lock-converter-0.0.2 \
  /nix/store/83wzy2vgh88vllvcvwfpg3xy25qfiz51-yarn-berry-3.8.7 \
  /nix/store/vdwxbr6xnn0igmmk60f1kj1qralgkksq-svgo-4.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- yarn-berry_3
- yarn-berry_3.tests.svgo
- yarn-berry_3.tests.version
- yarn-berry_3.tests.yarn-lock-converter

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- yarn-berry_3
- yarn-berry_3.tests.svgo
- yarn-berry_3.tests.version
- yarn-berry_3.tests.yarn-lock-converter

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- yarn-berry_3
- yarn-berry_3.tests.svgo
- yarn-berry_3.tests.version
- yarn-berry_3.tests.yarn-lock-converter
