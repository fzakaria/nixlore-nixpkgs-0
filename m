From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kuma: 2.12.3 -> 2.13.6
Date: Sun, 17 May 2026 11:29:32 +0000
Message-ID: <521224.c4470444164@nixpkgs.nixlore.dev>
In-Reply-To: <521224@nixpkgs.nixlore.dev>
References: <521224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521224#issuecomment-4470444164
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521224`
Commit: [`4a6121c4fd93b8a1936599902ba118ca17c58202`](https://github.com/NixOS/nixpkgs/commit/4a6121c4fd93b8a1936599902ba118ca17c58202) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a6121c4fd93b8a1936599902ba118ca17c58202..pull/521224/head))
Merge: [`0beaa1f4e5654c8b315160585f9ab3fd6091c73f`](https://github.com/NixOS/nixpkgs/commit/0beaa1f4e5654c8b315160585f9ab3fd6091c73f)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25989134574

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521224-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/vc6hl01xnk3ijcn47dp6693xh65abgwq-kuma-cp-2.13.6 \
  /nix/store/hqvaymn5jnckhpzq9z4ca3kq8yqgilqk-kuma-dp-2.13.6 \
  /nix/store/3rzq8hjc842lny2mc65a2fjdn3djysqm-kuma-experimental-2.13.6 \
  /nix/store/i2ipla7s6q5k4cvmrlj9dpgyqwhsk6mj-kuma-2.13.6 \
  /nix/store/84cv6f8v6wjwzgyg5irv4bvmqa5gjwcy-kumactl-2.13.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521224-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ala1rscd84va9xm22ycwbn2mq4g6mxvf-kuma-2.13.6 \
  /nix/store/gpqnclwdyc7yvm1rpijc5gkxypwwria6-kuma-cp-2.13.6 \
  /nix/store/pd08nwnrwqx5fa8qcma5cbmns5r9mg0v-kuma-dp-2.13.6 \
  /nix/store/xy6y29gzby4y69fka5lryixyi9scjhmz-kuma-experimental-2.13.6 \
  /nix/store/ladg7gz38az083rchc5f4i3x0zj5r48q-kumactl-2.13.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521224-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/jifwjgdnxhdsa63zdha5m1ri9mvzd8mv-kuma-cp-2.13.6 \
  /nix/store/0y49yain7m13iyin8ky36dlhl4sv3gha-kuma-dp-2.13.6 \
  /nix/store/6i96fpq6nzn6szpp4wv2a127n90a893r-kumactl-2.13.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521224-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/baqcdrld1swpwry4im3dk9rlf5mrvg11-kuma-cp-2.13.6 \
  /nix/store/334fiv55g7z3pf3pv0sm0zk9nfg0zrb5-kuma-dp-2.13.6 \
  /nix/store/fmspkhp64d53mg1gparr7y0svq302h8z-kumactl-2.13.6
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- kuma
- kuma-cp
- kuma-dp
- kuma-experimental
- kumactl

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- kuma
- kuma-cp
- kuma-dp
- kuma-experimental
- kumactl

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- kuma
- kuma-experimental

  :white_check_mark: 3 packages built:

- kuma-cp
- kuma-dp
- kumactl

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- kuma
- kuma-experimental

  :white_check_mark: 3 packages built:

- kuma-cp
- kuma-dp
- kumactl
