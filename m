From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slirp4netns: 1.3.5 -> 1.3.6
Date: Wed, 21 Oct 2026 11:38:13 +0000
Message-ID: <569655.c6314970012@nixpkgs.nixlore.dev>
In-Reply-To: <569655@nixpkgs.nixlore.dev>
References: <569655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569655#issuecomment-6314970012
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569655`
Commit: [`dfbe27c2b0ac0ef5c90335c85067f5181f3bb0ab`](https://github.com/NixOS/nixpkgs/commit/dfbe27c2b0ac0ef5c90335c85067f5181f3bb0ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dfbe27c2b0ac0ef5c90335c85067f5181f3bb0ab..pull/569655/head))
Merge: [`7a85f43657d8cbd87344fa954b024b729b3b5af7`](https://github.com/NixOS/nixpkgs/commit/7a85f43657d8cbd87344fa954b024b729b3b5af7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39586957317/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qmc0vmcl6dl2w4679bjx6j5x3qxs0md9-gefyra-2.5.6 \
  /nix/store/zpnlwdxxd29ccrpvj8w6f5yn1wdngiiv-copacetic-0.14.2 \
  /nix/store/3nrjkaji7dn0is269lnhac0gk3yhabfk-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/12h3gpbsa4c08k7fvmipk4fb1sz6yl9f-colima-0.10.3 \
  /nix/store/rcq4j0v28lbza74qj3dm554jy5kwip7r-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/rp84sxiaqi0q1745ifyi4svyxbyprwmp-fn-0.6.70 \
  /nix/store/n58ddszswsakqm69rdqpzwky4a13f4ng-slirp4netns-1.3.6 \
  /nix/store/ghjnqapmg7fgk3mi6ng6hqc903abygq4-buildah-1.45.2-man \
  /nix/store/qnbgp8507swzrlnd32m5d49s09riza3a-airlift-0.4.0 \
  /nix/store/syvlzk7q5m96cdx40jnqx8kvi4fmhk8r-python3.13-jupyter-repo2docker-2025.12.0 \
  /nix/store/9yys2nlj7x93xz3hdnq1afhy0gqpi1ys-devcontainer-0.89.0 \
  /nix/store/y5h8l15r8ld3cj88iic3pd43405qhk0m-krunvm-0.2.6 \
  /nix/store/6qmivf9nyi52iwp3iwwnpl8xczg2j71y-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/hn0rb1rg9chhh964gz04szq4gq2rcih9-slirp4netns-1.3.6-man \
  /nix/store/rqzzh12ivm2c61k0jd7msbq8h6d89x95-docker-sbom-0.7.0 \
  /nix/store/24qfsv88frkkrvkwmx06rkbndaprd5ad-guix-1.5.0-unstable-2026-08-23 \
  /nix/store/sdpm68pnr8aak7kk2lrgagapmsbj6cb8-wrkflw-0.8.0 \
  /nix/store/q31pbdkras5qmdbv9x54zk3agk8vqrq7-airlift-0.4.0-dist \
  /nix/store/lyifbnymdbv1b6iv5ib3clg3pswwg8ry-docker-25.0.16 \
  /nix/store/1wwgvzgq1v3ni46v5qrc1nsrn9yqb7hq-docker-29.9.1 \
  /nix/store/js82xkn7g00pd971rj06m564yr32c3q4-clickable-8.10.0-dist \
  /nix/store/2s6l7vnd05r6bdc910lbdl8yn501w8nn-pipework-2017-08-22 \
  /nix/store/05q17kxv6zgd40rfmfjrs1ll99hl4c1w-buildah-wrapper-1.45.2 \
  /nix/store/j86m8rfy1950ngr40l1vg97fqh3cs9iy-clickable-8.10.0 \
  /nix/store/v3la4v0hvyyrhhggc4k6ryga9vcisafv-charliecloud-0.38 \
  /nix/store/4dvmn2qm842408s9zw4jynv7skbw8d9k-docker-language-server-0.20.1 \
  /nix/store/hi9y5wjzs9dv8l0gsc3fmq8cbdh70lj0-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/a48ljdaxd689rywmkylv693cgpxffk60-docker-gc-0.1.0-unstable-2015-10-05
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h00xi43kv71sb9d148lzz87j78qkbp7b-guix-1.5.0-unstable-2026-08-23 \
  /nix/store/ph6n7kc3pp7pzlh5y4p70d9ya07njngh-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/mck0ch22qbpaflj06a2wfah8a5py3pq5-buildah-1.45.2-man \
  /nix/store/gsb8p6l83r9yzlp70c0mlqh1zzdzgy4c-slirp4netns-1.3.6 \
  /nix/store/fv6azzwfvdd7i1jnxqahr5w1i2xa3mhn-docker-language-server-0.20.1 \
  /nix/store/gli266dl060sjyys9dxq37hk20lb2nqb-slirp4netns-1.3.6-man \
  /nix/store/mavalzqv97xg4swkklk7wrd0q2g067qv-docker-25.0.16 \
  /nix/store/k5lwlpm184aa4vqnmrzhgklc39mzml5i-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/kk39dlviv7nmmzji6cjmncgv84y3bvws-devcontainer-0.89.0 \
  /nix/store/6sfyd9zljvpb04acgzzllbrkbp92v7sg-charliecloud-0.38 \
  /nix/store/c8h3x1ffvqkqj1pdjbcqifhsqrw4qngz-airlift-0.4.0 \
  /nix/store/bg6jv552phhcxyiwfl51ss4gjh7rcjcz-docker-sbom-0.7.0 \
  /nix/store/ffabb1db22aj8lx95xyak15c0k6w012p-wrkflw-0.8.0 \
  /nix/store/mi9ra4r1zdhrs3b7d6dz82y5yfiihvim-fn-0.6.70 \
  /nix/store/5dznhv3w34j8v5dn27y7mjjwnljxlvkn-colima-0.10.3 \
  /nix/store/xqhmaz4dpv9g0dmybk0fb1403fq5qvzz-clickable-8.10.0-dist \
  /nix/store/qmgyxwq3w4vjfab9nnaq4ixxihxmcmfx-docker-gc-0.1.0-unstable-2015-10-05 \
  /nix/store/vmdnsya5amg4slyhaffzd3wkw3bwxlgn-airlift-0.4.0-dist \
  /nix/store/annb0yynl9bzxq7a4sl9jsznbvxjnb67-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/qxbfa420yyyr5sq1k3psrpqgfclq8lfg-clickable-8.10.0 \
  /nix/store/b0rsfriwfilr4gj5275dca2rkhwy3y4s-docker-29.9.1 \
  /nix/store/fspiw0kp47kw132912irs7ybaca0xx8d-copacetic-0.14.2 \
  /nix/store/crx8cbl497jxfsfi0zpa3bscrf14cyk2-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/9xsq7zkrdq9lwfsnbfia6a6y7jm5506q-gefyra-2.5.6 \
  /nix/store/fx5nkz3a54sbbg7gs751j6gyqd1s3mr5-buildah-wrapper-1.45.2 \
  /nix/store/4by49rv2gjj0ckmvkbkayzaxd99cwlh0-python3.13-jupyter-repo2docker-2025.12.0 \
  /nix/store/prym35yk863c6hv5vg5q19ci5zs63kb4-krunvm-0.2.6
```
---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- charliecloud
- airlift
- buildah
- clickable
- copacetic
- docker (docker_29)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- fn-cli
- gefyra
- guix
- krunvm
- pipework
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
- slirp4netns
- wrkflw
- devcontainer
- colima

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pipework

  :white_check_mark: 21 packages built:

- charliecloud
- clickable
- airlift
- copacetic
- buildah
- docker (docker_29)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- fn-cli
- gefyra
- guix
- krunvm
- devcontainer
- python313Packages.jupyter-repo2docker
- slirp4netns
- wrkflw
- python314Packages.jupyter-repo2docker
- colima

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
