From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allegro5: 5.2.10.1 -> 5.2.11.3
Date: Sun, 17 May 2026 05:10:35 +0000
Message-ID: <521156.c4469415335@nixpkgs.nixlore.dev>
In-Reply-To: <521156@nixpkgs.nixlore.dev>
References: <521156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521156#issuecomment-4469415335
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521156`
Commit: [`8207fbac7edc72ee16fde60cae2009bc34316a61`](https://github.com/NixOS/nixpkgs/commit/8207fbac7edc72ee16fde60cae2009bc34316a61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8207fbac7edc72ee16fde60cae2009bc34316a61..pull/521156/head))
Merge: [`b2d772ef393433b3a761b521cf006b4e57723619`](https://github.com/NixOS/nixpkgs/commit/b2d772ef393433b3a761b521cf006b4e57723619)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25981758425

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521156-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ygsp41qs88w2l5mg5r1l7b4j7nglq6mg-allegro-5.2.11.3 \
  /nix/store/dh0dy4zldzdp623la3cn4q00q8rzkz5v-allegro-5.2.11.3-dev \
  /nix/store/v6rr1hdh8dsd3sjdakv67lvik7fvb9ks-animatch-1.0.3 \
  /nix/store/zi9zlmhzgqwjwy9sjqaqndfdg3vggji2-dwarf-fortress-full-53.11 \
  /nix/store/fvz7lwyrn30d1j5m8s5b52alp7hhqmf5-dwarf-therapist-42.1.21 \
  /nix/store/dzgfg5chzwn7qfd789p63l3v00pibgci-liberation-circuit-1.3-unstable-2022-01-02 \
  /nix/store/xsm99lcv0ym75dwxdiiard16fx7na7fg-opensurge-0.6.1.2 \
  /nix/store/0j6bs649i26mf5z00x8207mghhahvsw7-sbcl-cl-liballegro-nuklear-20260101-git
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521156-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/j8vr7myjkxzlgvcml6y0fkrdjxqr1hpn-allegro-5.2.11.3 \
  /nix/store/1q8b4jxvwm82hx09lprdskjwabvn7ac5-allegro-5.2.11.3-dev \
  /nix/store/rbbjkgs878q10vjndarg3gb2193llxjq-animatch-1.0.3 \
  /nix/store/m6jij9lpgb6pvhv3pdd1l1w5309bq1cy-liberation-circuit-1.3-unstable-2022-01-02 \
  /nix/store/fh33jwh32biqgqmmpgzvpgd63aqlna63-opensurge-0.6.1.2 \
  /nix/store/vq0ikgzxq6cqzxc41lva0pr76xxvg7x9-sbcl-cl-liballegro-nuklear-20260101-git
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521156-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/m0lffac7zlxqkq47x9rd3zcjkgksrsgl-allegro-5.2.11.3 \
  /nix/store/dm31bp3cpgjfwds08mfyd2684dn0fnqq-allegro-5.2.11.3-dev \
  /nix/store/6ydvx4hdbvpjv26j55706216s383pz1q-animatch-1.0.3 \
  /nix/store/88qmsh9g6vyx3fwx3myjj8hmlwz2iivi-opensurge-0.6.1.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521156-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/hpc48wb79rr48bjzcrb5bfg6i4w4ppi9-allegro-5.2.11.3 \
  /nix/store/0r16mq8p8sjpkx405963c3xn52d56x6s-allegro-5.2.11.3-dev \
  /nix/store/hfjzcpx7sjvalgrclwpxwcvzwwa7875g-animatch-1.0.3 \
  /nix/store/ryrv8jsk61xkj9abi03gvl3y4b88az11-opensurge-0.6.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- allegro5
- allegro5.dev
- animatch
- dfhack (dwarf-fortress-full, dwarf-fortress-packages.dwarf-fortress-full)
- dwarf-therapist (dwarf-fortress-packages.dwarf-therapist)
- liberation-circuit
- opensurge
- sbclPackages.cl-liballegro-nuklear

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- allegro5
- allegro5.dev
- animatch
- liberation-circuit
- opensurge
- sbclPackages.cl-liballegro-nuklear

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- allegro5
- allegro5.dev
- animatch
- opensurge

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- sbclPackages.cl-liballegro-nuklear

  :white_check_mark: 4 packages built:

- allegro5
- allegro5.dev
- animatch
- opensurge
