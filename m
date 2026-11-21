From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mitmproxy-macos: fix hash for 0.12.16
Date: Sat, 21 Nov 2026 05:51:49 +0000
Message-ID: <591156.c7058221942@nixpkgs.nixlore.dev>
In-Reply-To: <591156@nixpkgs.nixlore.dev>
References: <591156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591156#issuecomment-7058221942
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ba6f2de`](https://github.com/Defelo/nixpkgs-review-gha/commit/ba6f2de8683b9bfbe57461a51fc78a82798ca1f8))

Command: `nixpkgs-review pr 591156`
Commit: [`f5ecff8b947a0b97385edb4471b0665b56f16835`](https://github.com/NixOS/nixpkgs/commit/f5ecff8b947a0b97385edb4471b0665b56f16835) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5ecff8b947a0b97385edb4471b0665b56f16835..pull/591156/head))
Merge: [`f4a7ed4d6d8df67b7b73458c5d61a2ba2bc6f91f`](https://github.com/NixOS/nixpkgs/commit/f4a7ed4d6d8df67b7b73458c5d61a2ba2bc6f91f)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/44871690258/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/byx5ms2nss847ifia04h9dxh149cyq5d-python3.13-mitmproxy-rs-0.12.16 \
  /nix/store/4vhlmz2f5a85j5m04ysdzn2kixyb810p-python3.13-mitmproxy-rs-0.12.16-dist \
  /nix/store/qa9rk3wv5h7nbn7jhms2b0sc38hqqrsy-python3.14-mitmproxy-rs-0.12.16-dist \
  /nix/store/r8m83jp6k1d551q5rlbz7ikn5hwrzdkr-python3.14-mitmproxy-macos-0.12.16 \
  /nix/store/gdbdj97ikpfwlv0lwzjik0six2igrjh1-python3.13-mitmproxy-macos-0.12.16-dist \
  /nix/store/g798djsrv9zzpwmrvy3difgg95yk70s6-python3.13-mitmproxy-macos-0.12.16 \
  /nix/store/59yy9hxaj530j9ydiwav1v1hjw2l7wss-python3.14-mitmproxy-12.3.1-dist \
  /nix/store/yjrd751pr8pis2c5nzk1v6jxryh57y2w-python3.14-mitmproxy-macos-0.12.16-dist \
  /nix/store/kma1ik6bx68xsbcn7ad9gsq040m6mxks-python3.14-mitmproxy-rs-0.12.16 \
  /nix/store/56ilq0wnsx47b88f98mc0hh27c9b62k8-python3.14-mitmproxy-12.3.1
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 5 packages built:

- mitmproxy
- python313Packages.mitmproxy-macos
- python313Packages.mitmproxy-rs
- python314Packages.mitmproxy-macos
- python314Packages.mitmproxy-rs
