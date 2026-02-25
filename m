From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceres-solver: 2.1.0 -> 2.2.0, python3Packages.opensfm: update, cleanup
Date: Wed, 25 Feb 2026 16:02:07 +0000
Message-ID: <489592.rc2853922780@nixpkgs.nixlore.dev>
In-Reply-To: <489592.patch.2ea79917df87@nixpkgs.nixlore.dev>
References: <489592@nixpkgs.nixlore.dev> <489592.patch.2ea79917df87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489592#discussion_r2853922780
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -26,40 +22,32 @@
> [...]
>    ];
>  
>    postPatch = ''
> -    substituteInPlace opensfm/src/CMakeLists.txt \
> -      --replace-fail "cmake_minimum_required(VERSION 3.0)" "cmake_minimum_required(VERSION 3.10)"
> -
>      rm opensfm/src/cmake/FindGlog.cmake
>      rm opensfm/src/cmake/FindGflags.cmake

```suggestion
```
