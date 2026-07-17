From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vtk-9.5.2
Date: Fri, 17 Jul 2026 00:45:34 +0000
Message-ID: <542757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542757
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Include vtk-9.5.2 in your packages, rebuild

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/unstable/nixpkgs.vtk-9.5.2.x86_64-linux/all

### Relevant log output

```console
Sourcing python-recompile-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/kp708rl5ygn75s6w1sy53jh5jyv4i3i9-VTK-9.5.2.tar.gz
source root is VTK-9.5.2
setting SOURCE_DATE_EPOCH to timestamp 1758139347 of file "VTK-9.5.2/vtkLogo.ico"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDI>
-- The C compiler identification is GNU 15.2.0
-- The CXX compiler identification is GNU 15.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/vdaz6sk455r8sbpi7wzaf9vlz5i9yyvx-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/vdaz6sk455r8sbpi7wzaf9vlz5i9yyvx-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Could not use git to determine source version, using version 
-- Performing Test HAVE_GCC_ERROR_RETURN_TYPE
-- Performing Test HAVE_GCC_ERROR_RETURN_TYPE - Success
-- Performing Test vtk_have_compiler_flag_Weverything
-- Performing Test vtk_have_compiler_flag_Weverything - Failed
-- Performing Test vtk_have_compiler_flag-CXX--wd4251
-- Performing Test vtk_have_compiler_flag-CXX--wd4251 - Failed
-- Performing Test vtk_have_compiler_flag-CXX--EHsc
-- Performing Test vtk_have_compiler_flag-CXX--EHsc - Failed
CMake Deprecation Warning at CMake/vtkWrapSettings.cmake:14 (message):
  Manually specifying `VTK_PYTHON_VERSION` is deprecated as only Python3 is
  supported.
Call Stack (most recent call first):
  CMakeLists.txt:101 (include)


-- Performing Test VTK_REQUIRE_LARGE_FILE_SUPPORT
-- Performing Test VTK_REQUIRE_LARGE_FILE_SUPPORT - Success
CMake Warning (dev) at CMake/vtkModule.cmake:2624 (cmake_parse_arguments):
  The LIBRARY_NAME_SUFFIX keyword was followed by an empty string or no value
  at all.  Policy CMP0174 is not set, so cmake_parse_arguments() will unset
  the _vtk_build_LIBRARY_NAME_SUFFIX variable rather than setting it to an
  empty string.
Call Stack (most recent call first):
  CMakeLists.txt:598 (vtk_module_build)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at CMake/vtkModule.cmake:2624 (cmake_parse_arguments):
  The VERSION keyword was followed by an empty string or no value at all.
  Policy CMP0174 is not set, so cmake_parse_arguments() will unset the
  _vtk_build_VERSION variable rather than setting it to an empty string.
Call Stack (most recent call first):
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.05 (Yarara), 26.05.20260630.95ca1e2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/leha44581/.config/nix/nix.conf:/nix/store/x8j2bjf320ly1mzwpaiidda8p1nmsinp-plasma-workspace-6.6.5/etc/xdg/nix/nix.conf:/nix/store/0hw4v2j63045vf2c0hb368z9ag3byaw1-kglobalacceld-6.6.5/etc/xdg/nix/nix.conf:/nix/store/9jvf866lawimzq4il3c2vjv5ikf6i6sf-baloo-6.26.0/etc/xdg/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/leha44581/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/leha44581/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/leha44581/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/leha44581/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8irgkyajbz4wll2mny1nwln8gz4wlsis-lix-2.94.2/share`
 - nixpkgs: `/nix/store/bdn0zqq9mqdc9ccwfnamx4lax9163xr1-source`
```

### Notify maintainers

@qbisi 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542757
