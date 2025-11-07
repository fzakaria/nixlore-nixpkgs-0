From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercell-wx: 0.4.9 -> 0.5.3
Date: Fri, 07 Nov 2025 23:51:34 +0000
Message-ID: <454201.c3505405221@nixpkgs.nixlore.dev>
In-Reply-To: <454201@nixpkgs.nixlore.dev>
References: <454201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454201#issuecomment-3505405221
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
