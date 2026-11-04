From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rubberband: clean up and fix on i686
Date: Wed, 04 Nov 2026 13:07:26 +0000
Message-ID: <583118.c6631430815@nixpkgs.nixlore.dev>
In-Reply-To: <583118@nixpkgs.nixlore.dev>
References: <583118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583118#issuecomment-6631430815
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 583118 -p rubberband -p ffmpeg-headless`
Commit: [`60ed66f2796aa8a25decacdeecc4e7041350e1e6`](https://github.com/NixOS/nixpkgs/commit/60ed66f2796aa8a25decacdeecc4e7041350e1e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60ed66f2796aa8a25decacdeecc4e7041350e1e6..pull/583118/head))
Merge: [`002e8bd8cb6057f7e15c3dcd01c6ae64cb9611af`](https://github.com/NixOS/nixpkgs/commit/002e8bd8cb6057f7e15c3dcd01c6ae64cb9611af)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41831914417/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/ihh9hvdxwn8x7dacz5pkk8nqxsrkgy09-ffmpeg-headless-9.0.2-dev \
  /nix/store/a0k5nv84jnfzljhkgarjdfqr2lasil3d-ffmpeg-headless-9.0.2 \
  /nix/store/j752dc97kklzwcsvhh5bdhh5jdxpxycv-ffmpeg-headless-9.0.2-man \
  /nix/store/xm2gnhglb8l8rw1ch6dg4mw0sqb1nk7n-ffmpeg-headless-9.0.2-data \
  /nix/store/hzig36pp5m4sb1lv8fhf2ynhfhv54qg4-ffmpeg-headless-9.0.2-lib \
  /nix/store/27g42qazalnj2224cxcqi6sk3fyzbm9l-ffmpeg-headless-9.0.2-doc \
  /nix/store/fqpym60z9jyv2a7cal8411axw7jbknxh-ffmpeg-headless-9.0.2-bin \
  /nix/store/7i9fh0s244gi4wzsfhi5v9p9075cxy0f-rubberband-4.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/0gnpj5frki9vax2aar3gjjrnr2fdh2n1-ffmpeg-headless-9.0.2-dev \
  /nix/store/ycmvm54lmxgyzmaprbrx6qx1aazg78bj-ffmpeg-headless-9.0.2-lib \
  /nix/store/1wb0zx2vfslhi0zjbnb9xgdbxyzc4b93-ffmpeg-headless-9.0.2-doc \
  /nix/store/sk2vnrw0hb8r9ccnkx3757mgvwjpn6iz-ffmpeg-headless-9.0.2-data \
  /nix/store/gdplg68p5pk1kp33haxmvcibj939xs6y-ffmpeg-headless-9.0.2-man \
  /nix/store/0wam5ij9zgxiihx88b98wxii1wzk8dr6-rubberband-4.0.0 \
  /nix/store/hn2whdjmaax0bdkjnqcndbja5hsa5hdd-ffmpeg-headless-9.0.2-bin \
  /nix/store/ra16z79vagxygbacxkphdj2sbkma8kna-ffmpeg-headless-9.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/fh64bps3yzlq1ci2khda3sbnfpnva7zk-ffmpeg-headless-9.0.2-dev \
  /nix/store/6lyhy6yviki3iil4nl8c53hbf8xf8lfn-ffmpeg-headless-9.0.2-doc \
  /nix/store/7018lkjfm908l6dlp3f05r15kj7isrnk-ffmpeg-headless-9.0.2 \
  /nix/store/jyylkblgk47jzp37bmv101jvw728005w-ffmpeg-headless-9.0.2-lib \
  /nix/store/nkfh53nws3nwkaaidc6358gvn9ll1vj9-ffmpeg-headless-9.0.2-data \
  /nix/store/m4fxir4r5vpy28aaj550j5vm6p4lv97w-ffmpeg-headless-9.0.2-man \
  /nix/store/kc3vabqffas3xclr10zskqj2kl0sf432-rubberband-4.0.0 \
  /nix/store/2hgfp6iwyvbjwl9p270wnwalq8a02hyz-ffmpeg-headless-9.0.2-bin
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- rubberband
- ffmpeg-headless

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- rubberband
- ffmpeg-headless

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- ffmpeg-headless
- rubberband
