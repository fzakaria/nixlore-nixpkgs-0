From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samplv1: fix lv2 plugin path
Date: Wed, 06 May 2026 21:27:41 +0000
Message-ID: <517441.rc3197605296@nixpkgs.nixlore.dev>
In-Reply-To: <517441.r4239693750@nixpkgs.nixlore.dev>
References: <517441@nixpkgs.nixlore.dev> <517441.r4239693750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517441#discussion_r3197605296
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/samplv1/fix_cmake_dirs.patch b/pkgs/by-name/sa/samplv1/fix_cmake_dirs.patch

patch is unnecesay when it can be solved with those lines in the package.nix
```nix
cmakeFlags = [
  "-DCMAKE_INSTALL_LIBDIR=lib"
];
```
