From: "mnixry" <mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: intel-oneapi.base
Date: Mon, 09 Mar 2026 11:06:53 +0000
Message-ID: <498190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498190
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```bash
NIXPKGS_ALLOW_UNFREE=true nix shell --impure pkgs.intel-oneapi.base
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
setting RPATH to: /nix/store/vl8jkqpr0l3fac3cxiy4nwc5paiww1lv-zlib-1.3.1/lib
auto-patchelf: 8 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libgbm.so.1 wanted by /nix/store/4s4z3zhi6183fry02plvmkc4w3wb2qd4-intel-oneapi-base-toolkit-2025.2.1.44/vtune/2025.4/bin64/vt>
warn: auto-patchelf ignoring missing libffi.so.6 wanted by /nix/store/4s4z3zhi6183fry02plvmkc4w3wb2qd4-intel-oneapi-base-toolkit-2025.2.1.44/vtune/2025.4/lib64/python/_ctypes.>
warn: auto-patchelf ignoring missing libgdbm.so.4 wanted by /nix/store/4s4z3zhi6183fry02plvmkc4w3wb2qd4-intel-oneapi-base-toolkit-2025.2.1.44/vtune/2025.4/lib64/python/_gdbm.c>
warn: auto-patchelf ignoring missing libopencl-clang.so.14 wanted by /nix/store/4s4z3zhi6183fry02plvmkc4w3wb2qd4-intel-oneapi-base-toolkit-2025.2.1.44/vtune/2025.4/bin64/gma/G>
error: auto-patchelf could not satisfy dependency libgbm.so.1 wanted by /nix/store/4s4z3zhi6183fry02plvmkc4w3wb2qd4-intel-oneapi-base-toolkit-2025.2.1.44/advisor/2025.2/lib64/>
warn: auto-patchelf ignoring missing libffi.so.6 wanted by /nix/store/4s4z3zhi6183fry02plvmkc4w3wb2qd4-intel-oneapi-base-toolkit-2025.2.1.44/advisor/2025.2/lib64/python/_ctype>
warn: auto-patchelf ignoring missing libgdbm.so.4 wanted by /nix/store/4s4z3zhi6183fry02plvmkc4w3wb2qd4-intel-oneapi-base-toolkit-2025.2.1.44/advisor/2025.2/lib64/python/_gdbm>
warn: auto-patchelf ignoring missing libcuda.so.1 wanted by /nix/store/4s4z3zhi6183fry02plvmkc4w3wb2qd4-intel-oneapi-base-toolkit-2025.2.1.44/mpi/2021.16/lib/mpi/libmpi_cu_hoo>
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.6-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260308.9dcb002`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/w2jcgb8c6yph72nsksa6zmc8qdna8ys4-source`


### Notify maintainers

@balsoft

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Ref: https://github.com/NixOS/nixpkgs/issues/367722

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498190
