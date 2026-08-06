From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yaziPlugins: update on 2026-08-05
Date: Thu, 06 Aug 2026 03:03:08 +0000
Message-ID: <549600.c5199901519@nixpkgs.nixlore.dev>
In-Reply-To: <549600@nixpkgs.nixlore.dev>
References: <549600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549600#issuecomment-5199901519
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549600`
Commit: [`394f463306310a22d3c05b54480ac1a96fe13a19`](https://github.com/NixOS/nixpkgs/commit/394f463306310a22d3c05b54480ac1a96fe13a19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/394f463306310a22d3c05b54480ac1a96fe13a19..pull/549600/head))
Merge: [`edc565c29bf4837e7ebc3bd69f8a5368d7542b4d`](https://github.com/NixOS/nixpkgs/commit/edc565c29bf4837e7ebc3bd69f8a5368d7542b4d)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/31067179053/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/c0zx10va8ygv6v7s1n4dddxjfp4addfy-piper.yazi-0-unstable-2026-08-02 \
  /nix/store/5k7nwvmz7mgihnw5qdl4nxlg2c21js8n-clipboard.yazi-0-unstable-2026-08-05 \
  /nix/store/zhq5zbxbv3k6amzmqk7hxi6jr4ifdj3n-keep-preferences.yazi-0-unstable-2026-08-05 \
  /nix/store/rdr82dgwydjxhrnfjyfys6hpxi028a8y-gvfs.yazi-0-unstable-2026-07-31 \
  /nix/store/dv78j11cgifnrb13yb0376ydgfknx5cr-git.yazi-0-unstable-2026-08-03
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/d8zk3s02ypwgy54adfnfv37b2n9q266z-git.yazi-0-unstable-2026-08-03 \
  /nix/store/ja6ri3lvfjz85i5wsp8n9nyxh63hy4sz-keep-preferences.yazi-0-unstable-2026-08-05 \
  /nix/store/8as59id5vy8zv0km9bvsjbxhs3fbhpgi-gvfs.yazi-0-unstable-2026-07-31 \
  /nix/store/w2phbvdd8sv78lbpm67gdgwdww6x9m8a-piper.yazi-0-unstable-2026-08-02 \
  /nix/store/9j5jhaxksk7g5i5jbv4dm1rr20adjprv-clipboard.yazi-0-unstable-2026-08-05
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/9kmj37v1g28xhf5xmrilx71hrnisliqa-git.yazi-0-unstable-2026-08-03 \
  /nix/store/qxs0x9bsxr6q6dr6m68av55ypaj71civ-clipboard.yazi-0-unstable-2026-08-05 \
  /nix/store/dh1njnrb95k8j6infm8zxzyfw7gipdar-keep-preferences.yazi-0-unstable-2026-08-05 \
  /nix/store/znigbl11imzc08r2brsjdzqpxlwa8v7w-piper.yazi-0-unstable-2026-08-02
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- yaziPlugins.clipboard
- yaziPlugins.git
- yaziPlugins.gvfs
- yaziPlugins.keep-preferences
- yaziPlugins.piper

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- yaziPlugins.clipboard
- yaziPlugins.git
- yaziPlugins.gvfs
- yaziPlugins.keep-preferences
- yaziPlugins.piper

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- yaziPlugins.clipboard
- yaziPlugins.git
- yaziPlugins.keep-preferences
- yaziPlugins.piper
