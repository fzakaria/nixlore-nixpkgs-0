From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaziPlugins: update on 2026-08-24
Date: Tue, 25 Aug 2026 03:01:39 +0000
Message-ID: <556135.c5404498690@nixpkgs.nixlore.dev>
In-Reply-To: <556135@nixpkgs.nixlore.dev>
References: <556135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556135#issuecomment-5404498690
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 556135`
Commit: [`b2f5b130bf16da2fdcc991fcdee257c4dfc6c5c4`](https://github.com/NixOS/nixpkgs/commit/b2f5b130bf16da2fdcc991fcdee257c4dfc6c5c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2f5b130bf16da2fdcc991fcdee257c4dfc6c5c4..pull/556135/head))
Merge: [`53e5bff57ab1223aa5f8f467af1c502a9f8e64a0`](https://github.com/NixOS/nixpkgs/commit/53e5bff57ab1223aa5f8f467af1c502a9f8e64a0)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/32803344569/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/9lw7rz1jwwxj34pmrdqgzkm3532a0hqa-recycle-bin.yazi-1.1.1 \
  /nix/store/6wci7s4lk0wqkw98kwg3hmdmwrjbr5n0-ouch.yazi-0.7.2 \
  /nix/store/xk9prhhbj4k5a9waxkdbklnji195grkq-mediainfo.yazi-0-unstable-2026-08-23 \
  /nix/store/66ps8q6j3fpm70axpdlwwfkc06809phn-sudo.yazi-0-unstable-2026-08-23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/s36kkrm537xfs7pncbnqxs8z8l0wnxpp-ouch.yazi-0.7.2 \
  /nix/store/qapmnd3qxqnrv97wriazwij4gn8vvgbx-sudo.yazi-0-unstable-2026-08-23 \
  /nix/store/w813mvz8kwy1q5lrk1cca1wpxljkcm8v-mediainfo.yazi-0-unstable-2026-08-23 \
  /nix/store/7c2zpn2c2kp5884h7jbaaxmikmar6cmm-recycle-bin.yazi-1.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/qbn6fgji9x5wjjshp0csf6137i69dml4-ouch.yazi-0.7.2 \
  /nix/store/7ibjjmdizkf3a08fgv02qmdnx3529piq-mediainfo.yazi-0-unstable-2026-08-23 \
  /nix/store/zipawi89vbbqjnxb9jj96ch81qjlp6qh-sudo.yazi-0-unstable-2026-08-23
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- yaziPlugins.mediainfo
- yaziPlugins.ouch
- yaziPlugins.recycle-bin
- yaziPlugins.sudo

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- yaziPlugins.mediainfo
- yaziPlugins.ouch
- yaziPlugins.recycle-bin
- yaziPlugins.sudo

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- yaziPlugins.mediainfo
- yaziPlugins.ouch
- yaziPlugins.sudo
