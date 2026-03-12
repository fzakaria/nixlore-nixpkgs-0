From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openblas: swap to CMake build to resolve duplicate symbols on aarch64
Date: Thu, 12 Mar 2026 19:16:06 +0000
Message-ID: <499299.c4049371386@nixpkgs.nixlore.dev>
In-Reply-To: <499299@nixpkgs.nixlore.dev>
References: <499299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499299#issuecomment-4049371386
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package pkgsCross.mingwW64.openblas --package openblas --package openblas.tests`
Commit: 51f4c0a1d760f694aeed0d5b84ce74378a461ad1

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- openblas
- openblas.dev (openblas.dev.dev)
- openblas.tests.R
- openblas.tests.R.man (openblas.tests.R.man.man, openblas.tests.R.man.tex)
- openblas.tests.R.tex (openblas.tests.R.tex.man, openblas.tests.R.tex.tex)
- openblas.tests.ceres-solver
- openblas.tests.ceres-solver.dev (openblas.tests.ceres-solver.dev.dev)
- openblas.tests.cmake
- openblas.tests.flint
- openblas.tests.giac
- openblas.tests.giac.doc (openblas.tests.giac.doc.doc)
- openblas.tests.numpy
- openblas.tests.numpy.dist (openblas.tests.numpy.dist.dist)
- openblas.tests.octave
- openblas.tests.opencv
- openblas.tests.opencv.cxxdev (openblas.tests.opencv.cxxdev.cxxdev, openblas.tests.opencv.cxxdev.package_tests)
- openblas.tests.opencv.package_tests (openblas.tests.opencv.package_tests.cxxdev, openblas.tests.opencv.package_tests.package_tests)
- openblas.tests.pkg-config
- openblas.tests.scikit-learn
- openblas.tests.scikit-learn.dist (openblas.tests.scikit-learn.dist.dist)
- openblas.tests.scipy
- openblas.tests.scipy.dist (openblas.tests.scipy.dist.dist)
- pkgsCross.mingwW64.openblas
- pkgsCross.mingwW64.openblas.dev (pkgsCross.mingwW64.openblas.dev.dev)

---
### `aarch64-darwin`

  :white_check_mark: 24 packages built:

- openblas
- openblas.dev (openblas.dev.dev)
- openblas.tests.R
- openblas.tests.R.man (openblas.tests.R.man.man, openblas.tests.R.man.tex)
- openblas.tests.R.tex (openblas.tests.R.tex.man, openblas.tests.R.tex.tex)
- openblas.tests.ceres-solver
- openblas.tests.ceres-solver.dev (openblas.tests.ceres-solver.dev.dev)
- openblas.tests.cmake
- openblas.tests.flint
- openblas.tests.giac
- openblas.tests.giac.doc (openblas.tests.giac.doc.doc)
- openblas.tests.numpy
- openblas.tests.numpy.dist (openblas.tests.numpy.dist.dist)
- openblas.tests.octave
- openblas.tests.opencv
- openblas.tests.opencv.cxxdev (openblas.tests.opencv.cxxdev.cxxdev, openblas.tests.opencv.cxxdev.package_tests)
- openblas.tests.opencv.package_tests (openblas.tests.opencv.package_tests.cxxdev, openblas.tests.opencv.package_tests.package_tests)
- openblas.tests.pkg-config
- openblas.tests.scikit-learn
- openblas.tests.scikit-learn.dist (openblas.tests.scikit-learn.dist.dist)
- openblas.tests.scipy
- openblas.tests.scipy.dist (openblas.tests.scipy.dist.dist)
- pkgsCross.mingwW64.openblas
- pkgsCross.mingwW64.openblas.dev (pkgsCross.mingwW64.openblas.dev.dev)
