From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3fs: 1.95 -> 1.97
Date: Sat, 30 May 2026 08:25:53 +0000
Message-ID: <525866.c4582266160@nixpkgs.nixlore.dev>
In-Reply-To: <525866@nixpkgs.nixlore.dev>
References: <525866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525866#issuecomment-4582266160
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525866`
Commit: [`c764eead0233a4c367b01640ca249d6329a87906`](https://github.com/NixOS/nixpkgs/commit/c764eead0233a4c367b01640ca249d6329a87906) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c764eead0233a4c367b01640ca249d6329a87906..pull/525866/head))
Merge: [`1734f975ba8cbfff37de21bfe9d928551e19afb4`](https://github.com/NixOS/nixpkgs/commit/1734f975ba8cbfff37de21bfe9d928551e19afb4)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26679066115

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525866-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8y5fdhk3a3344lwi5hdp1c15k16jgng4-s3fs-fuse-1.97
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525866-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qcpbr71bs8ys3xh2r5dd8qxh8v2mkivj-s3fs-fuse-1.97
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- s3fs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- s3fs

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- s3fs

---

s3fs
<pre>checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for sys/xattr.h... yes
checking for attr/xattr.h... no
checking for sys/extattr.h... no
checking for fallocate... no
checking pkg-config is at least version 0.9.0... yes
checking for fuse-t &gt;= 1.0.20... no
checking for fuse3 &gt;= 2.7.3... no
configure: error: Package requirements (fuse3 &gt;= 2.7.3) were not met:

No package &#x27;fuse3&#x27; found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables fuse_library_checking_CFLAGS
and fuse_library_checking_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- s3fs

---

s3fs
<pre>checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for sys/xattr.h... yes
checking for attr/xattr.h... no
checking for sys/extattr.h... no
checking for fallocate... no
checking pkg-config is at least version 0.9.0... yes
checking for fuse-t &gt;= 1.0.20... no
checking for fuse3 &gt;= 2.7.3... no
configure: error: Package requirements (fuse3 &gt;= 2.7.3) were not met:

No package &#x27;fuse3&#x27; found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables fuse_library_checking_CFLAGS
and fuse_library_checking_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.</pre>
