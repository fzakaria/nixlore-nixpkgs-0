From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyvips: 3.0.0 -> 3.1.1
Date: Sun, 18 Jan 2026 11:02:13 +0000
Message-ID: <469839.c3765171684@nixpkgs.nixlore.dev>
In-Reply-To: <469839@nixpkgs.nixlore.dev>
References: <469839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469839#issuecomment-3765171684
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.sfepy
- python312Packages.sfepy.dist

  :white_check_mark: 28 packages built:

- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pyvips
- python312Packages.pyvips.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.scooby
- python312Packages.scooby.dist
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvips
- python313Packages.pyvips.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.scooby
- python313Packages.scooby.dist

---

Error logs: `x86_64-linux`

python312Packages.sfepy
<pre>  File &quot;/nix/store/rwqk1879fwyz3yf25p46kywhfv8vbfa3-python3.12-scikit-build-0.18.1/lib/python3.12/site-packages/skbuild/setuptools_wrap.py&quot;, line 668, in setup
    cmkr.make(make_args, install_target=cmake_install_target, env=env)
  File &quot;/nix/store/rwqk1879fwyz3yf25p46kywhfv8vbfa3-python3.12-scikit-build-0.18.1/lib/python3.12/site-packages/skbuild/cmaker.py&quot;, line 696, in make
    self.make_impl(clargs=clargs, config=config, source_dir=source_dir, install_target=install_target, env=env)
  File &quot;/nix/store/rwqk1879fwyz3yf25p46kywhfv8vbfa3-python3.12-scikit-build-0.18.1/lib/python3.12/site-packages/skbuild/cmaker.py&quot;, line 741, in make_impl
    raise SKBuildError(msg)

An error occurred while building with CMake.
  Command:
    /nix/store/wmb16s8hw1vd25vvidwnncpzq126lcz3-cmake-4.1.2/bin/cmake --build . --target install --config Release --
  Install target:
    install
  Source directory:
    /build/source
  Working directory:
    /build/source/_skbuild/linux-x86_64-3.12/cmake-build
Please check the install target is valid and see CMake&#x27;s output for more information.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python312Packages.sfepy
- python312Packages.sfepy.dist

  :white_check_mark: 28 packages built:

- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pyvips
- python312Packages.pyvips.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.scooby
- python312Packages.scooby.dist
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvips
- python313Packages.pyvips.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.scooby
- python313Packages.scooby.dist

---

Error logs: `aarch64-linux`

python312Packages.sfepy
<pre>  File &quot;/nix/store/hr6zxfzhpgkm1w6c21s2pmvi7rgwj2zn-python3.12-scikit-build-0.18.1/lib/python3.12/site-packages/skbuild/setuptools_wrap.py&quot;, line 668, in setup
    cmkr.make(make_args, install_target=cmake_install_target, env=env)
  File &quot;/nix/store/hr6zxfzhpgkm1w6c21s2pmvi7rgwj2zn-python3.12-scikit-build-0.18.1/lib/python3.12/site-packages/skbuild/cmaker.py&quot;, line 696, in make
    self.make_impl(clargs=clargs, config=config, source_dir=source_dir, install_target=install_target, env=env)
  File &quot;/nix/store/hr6zxfzhpgkm1w6c21s2pmvi7rgwj2zn-python3.12-scikit-build-0.18.1/lib/python3.12/site-packages/skbuild/cmaker.py&quot;, line 741, in make_impl
    raise SKBuildError(msg)

An error occurred while building with CMake.
  Command:
    /nix/store/8jx75ip66hz2m7rjs6x969v7nm86xvrx-cmake-4.1.2/bin/cmake --build . --target install --config Release --
  Install target:
    install
  Source directory:
    /build/source
  Working directory:
    /build/source/_skbuild/linux-aarch64-3.12/cmake-build
Please check the install target is valid and see CMake&#x27;s output for more information.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-darwin`

  :white_check_mark: 30 packages built:

- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pyvips
- python312Packages.pyvips.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.scooby
- python312Packages.scooby.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvips
- python313Packages.pyvips.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.scooby
- python313Packages.scooby.dist
