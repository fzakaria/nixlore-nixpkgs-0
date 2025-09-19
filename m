From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Fix $dev/.../source/arch for arm64 COMPAT_VDSO=y
Date: Fri, 19 Sep 2025 01:35:01 +0000
Message-ID: <444051.c3310180032@nixpkgs.nixlore.dev>
In-Reply-To: <444051@nixpkgs.nixlore.dev>
References: <444051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444051#issuecomment-3310180032
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes building `linuxPackages.zfs_2_3` with clang on arm64, it had been failing with this error:

```
zfs-kernel> checking whether CONFIG_MODULES is defined... no
zfs-kernel> configure: error:
zfs-kernel>             *** This kernel does not include the required loadable module
zfs-kernel>             *** support!
```
