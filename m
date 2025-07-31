From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.intel-extension-for-pytorch: init at 2.7.0
Date: Thu, 31 Jul 2025 15:00:54 +0000
Message-ID: <429869.c3140316038@nixpkgs.nixlore.dev>
In-Reply-To: <429869@nixpkgs.nixlore.dev>
References: <429869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429869#issuecomment-3140316038
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently failing to build `third_party/ideep/mkl-dnn`:
```
-- Found OpenMP_C: -fopenmp (found version "4.5")
-- Could NOT find OpenMP_CXX (missing: OpenMP_CXX_FLAGS OpenMP_CXX_LIB_NAMES)
-- Could NOT find OpenMP (missing: OpenMP_CXX_FOUND) (found version "4.5")
----------DPCPP_HOST_COMPILER_KIND: DEFAULT
CMake Error at third_party/ideep/mkl-dnn/cmake/OpenMP.cmake:91 (message):
  OpenMP library could not be found.  Proceeding might lead to highly
  sub-optimal performance.
Call Stack (most recent call first):
  third_party/ideep/mkl-dnn/CMakeLists.txt:89 (include)
```
