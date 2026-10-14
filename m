From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sydbox: 3.51.2 -> 3.59.0
Date: Wed, 14 Oct 2026 07:22:00 +0000
Message-ID: <573693.c6163122381@nixpkgs.nixlore.dev>
In-Reply-To: <573693@nixpkgs.nixlore.dev>
References: <573693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573693#issuecomment-6163122381
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 573693 -a pkgsStatic.sydbox`
Commit: [`98e2486e8d9963718261937fc221bf6e18baaf8d`](https://github.com/NixOS/nixpkgs/commit/98e2486e8d9963718261937fc221bf6e18baaf8d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98e2486e8d9963718261937fc221bf6e18baaf8d..pull/573693/head))
Merge: [`8a881a11ac90c9a5b35eed7f41c19dfd1a4cf88c`](https://github.com/NixOS/nixpkgs/commit/8a881a11ac90c9a5b35eed7f41c19dfd1a4cf88c)

Triggered by @hmenke (1903556)
Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/38524493881/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/5h8s443z7z3wg8q56mzxwjglqdg0avx5-sydbox-3.59.0-man \
  /nix/store/sgriczgljbs11vvlh25rv95sxggnfw7z-sydbox-3.59.0 \
  /nix/store/sf5q222g14cc5l78vpch011zpg1xdc8j-sydbox-static-x86_64-unknown-linux-musl-3.59.0-man \
  /nix/store/zgapckdd58xgzk50bzznv82m37vry2hq-sydbox-static-x86_64-unknown-linux-musl-3.59.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/70p93ql26sn5mpl05qnvbgmk0q57x87v-sydbox-3.59.0 \
  /nix/store/a7vw690acz1fcy6yyshlxdc2a3gg0bsj-sydbox-static-aarch64-unknown-linux-musl-3.59.0-man \
  /nix/store/8k0dqrmq7shvy5w28fsf6mf365hi96ib-sydbox-3.59.0-man \
  /nix/store/6g5k8yd96wmvjpayp7fdwnddbxdhyrvk-sydbox-static-aarch64-unknown-linux-musl-3.59.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- sydbox
- pkgsStatic.sydbox

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- sydbox
- pkgsStatic.sydbox
