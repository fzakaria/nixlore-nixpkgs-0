From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercell-wx: 0.4.9 -> 0.5.3
Date: Sat, 08 Nov 2025 21:12:29 +0000
Message-ID: <454201.c3506918307@nixpkgs.nixlore.dev>
In-Reply-To: <454201@nixpkgs.nixlore.dev>
References: <454201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454201#issuecomment-3506918307
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing with
```
CMake Error at scwx-qt/scwx-qt.cmake:764 (find_package):
  By not providing "Findmesa-glu.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "mesa-glu",
  but CMake did not find one.

  Could not find a package configuration file provided by "mesa-glu" with any
  of the following names:

    mesa-gluConfig.cmake
    mesa-glu-config.cmake

  Add the installation prefix of "mesa-glu" to CMAKE_PREFIX_PATH or set
  "mesa-glu_DIR" to a directory containing one of the above files.  If
  "mesa-glu" provides a separate development package or SDK, be sure it has
  been installed.
Call Stack (most recent call first):
  scwx-qt/CMakeLists.txt:8 (include)


-- Configuring incomplete, errors occurred!
```

I'll keep trying to fix it tomorrow.

> I managed to get it building with these changes on top of yours. Unfortunately, I'm not sure of a clean way to suggest these on this PR directly.
> 
> [aware70@79e849b](https://github.com/aware70/nixpkgs/commit/79e849bf3e5480e7189303fc3911d78316938d25)

Thanks! I integrated your changes (and added you as a co-author of the commit).
I am running the compilation now.
