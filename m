From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pandas-stubs
Date: Fri, 10 Jul 2026 22:40:04 +0000
Message-ID: <540536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540536
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Attempt to install `python314Packages.pandas-stubs` or `python313Packages.pandas-stubs` from `unstable`
2. Get a build failure ([3.14](https://hydra.nixos.org/build/337031194/nixlog/1), [3.13](https://hydra.nixos.org/build/336999233/log))

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/337031194

### Relevant log output
```console
Successfully built pandas_stubs-2.3.3.260113-py3-none-any.whl
…
=========================== short test summary info ============================
FAILED tests/arrays/test_numpy_extension_array.py::test_construction_sequence[missing_values2-list] - RuntimeError: Expected type '<class 'pandas.arrays.NumpyExtensionArray'>' b...
FAILED tests/arrays/test_numpy_extension_array.py::test_construction_sequence[missing_values2-tuple] - RuntimeError: Expected type '<class 'pandas.arrays.NumpyExtensionArray'>' b...
FAILED tests/arrays/test_numpy_extension_array.py::test_construction_sequence[missing_values2-UserList] - RuntimeError: Expected type '<class 'pandas.arrays.NumpyExtensionArray'>' b...
FAILED tests/arrays/test_numpy_extension_array.py::test_construction_sequence[missing_values4-list] - RuntimeError: Expected type '<class 'pandas.arrays.NumpyExtensionArray'>' b...
FAILED tests/arrays/test_numpy_extension_array.py::test_construction_sequence[missing_values4-tuple] - RuntimeError: Expected type '<class 'pandas.arrays.NumpyExtensionArray'>' b...
FAILED tests/arrays/test_numpy_extension_array.py::test_construction_sequence[missing_values4-UserList] - RuntimeError: Expected type '<class 'pandas.arrays.NumpyExtensionArray'>' b...
FAILED tests/arrays/test_numpy_extension_array.py::test_construction_sequence[missing_values5-list] - RuntimeError: Expected type '<class 'pandas.arrays.NumpyExtensionArray'>' b...
FAILED tests/arrays/test_numpy_extension_array.py::test_construction_sequence[missing_values5-tuple] - RuntimeError: Expected type '<class 'pandas.arrays.NumpyExtensionArray'>' b...
FAILED tests/arrays/test_numpy_extension_array.py::test_construction_sequence[missing_values5-UserList] - RuntimeError: Expected type '<class 'pandas.arrays.NumpyExtensionArray'>' b...
FAILED tests/arrays/test_numpy_extension_array.py::test_construction_sequence[missing_values6-list] - RuntimeError: Expected type '<class 'pandas.arrays.NumpyExtensionArray'>' b...
FAILED tests/arrays/test_numpy_extension_array.py::test_construction_sequence[missing_values6-tuple] - RuntimeError: Expected type '<class 'pandas.arrays.NumpyExtensionArray'>' b...
FAILED tests/arrays/test_numpy_extension_array.py::test_construction_sequence[missing_values6-UserList] - RuntimeError: Expected type '<class 'pandas.arrays.NumpyExtensionArray'>' b...
FAILED tests/frame/test_frame.py::test_pivot_table_aggfunc_numpy_ufunc - Failed: DID NOT WARN. No warnings of type (<class 'FutureWarning'>,) were e...
FAILED tests/frame/test_frame.py::test_pivot_table_aggfunc_list - Failed: DID NOT WARN. No warnings of type (<class 'FutureWarning'>,) were e...
FAILED tests/frame/test_frame.py::test_pivot_table_aggfunc_dict - Failed: DID NOT WARN. No warnings of type (<class 'FutureWarning'>,) were e...
FAILED tests/scalars/test_scalars.py::test_timedelta_properties_methods - DeprecationWarning: The 'generic' unit for NumPy timedelta is deprecated, a...
FAILED tests/series/test_agg.py::test_agg_complex - Failed: DID NOT WARN. No warnings of type (<class 'numpy.exceptions.Complex...
FAILED tests/test_dtypes.py::test_sparse_dtype - DeprecationWarning: The 'generic' unit for NumPy timedelta is deprecated, a...
FAILED tests/test_pandas.py::test_isna - DeprecationWarning: The 'generic' unit for NumPy timedelta is deprecated, a...
FAILED tests/test_pandas.py::test_pivot_table_aggfunc_numpy_ufunc - Failed: DID NOT WARN. No warnings of type (<class 'FutureWarning'>,) were e...
FAILED tests/test_pandas.py::test_pivot_table_aggfunc_list - Failed: DID NOT WARN. No warnings of type (<class 'FutureWarning'>,) were e...
FAILED tests/test_pandas.py::test_pivot_table_aggfunc_dict - Failed: DID NOT WARN. No warnings of type (<class 'FutureWarning'>,) were e...
FAILED tests/test_timefuncs.py::test_timedelta_range - DeprecationWarning: The 'generic' unit for NumPy timedelta is deprecated, a...
========== 23 failed, 2173 passed, 10 skipped, 46 deselected in 9.55s ==========
```
### Additional context

Upstream issue https://github.com/pandas-dev/pandas-stubs/issues/1786

### System metadata

fetching path input 'path:/nix/store/v20zws3a93kdngwc3fgd9c8p3jvnar6j-source'
these 14 paths will be fetched (80.67 MiB download, 260.17 MiB unpacked):
  /nix/store/iz5lckcsg66r223si2gck7csk2hihj0m-binutils-wrapper-2.44
  /nix/store/762xf2r1zmpyk5m2jk2k51iyrz1cj7s8-expand-response-params
  /nix/store/018l43lbsqbrsasrfdcxxb5s4s161fkr-file-5.45
  /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0
  /nix/store/8v97ngkcpfzgghwnnr7fsz33p2x22gy9-gcc-wrapper-14.3.0
  /nix/store/7n5v17xplf71jkc7km6kk6midfzmd3s7-gmp-6.3.0
  /nix/store/ay97s1f26l2l965g2wxiy9is8k7yngsi-gnu-config-2024-01-01
  /nix/store/djjc508wnfdwmkv5xrxxqx5r2v09yxfp-gnumake-4.4.1
  /nix/store/agj742h6zh3d5xwr1z0kd83jbf466fv3-isl-0.20
  /nix/store/yjvlpi792ihsf7n6ciwfzb4r0avsa4wd-libmpc-1.3.1
  /nix/store/xns8hyvcxcj38sn3zfqdyzjs0647g0hx-mpfr-4.2.2
  /nix/store/5mrhn7sj5hmx1sqqj1568sya450yarvx-patchelf-0.15.2
  /nix/store/0i25iw4373868kjqhafvmd6pn1wwzkh3-stdenv-linux
  /nix/store/4s62rh5iq4n39jh159vnyhcw5vcxd4dn-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/ay97s1f26l2l965g2wxiy9is8k7yngsi-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/018l43lbsqbrsasrfdcxxb5s4s161fkr-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/5mrhn7sj5hmx1sqqj1568sya450yarvx-patchelf-0.15.2' from 'https://cache.nixos.org'...
copying path '/nix/store/djjc508wnfdwmkv5xrxxqx5r2v09yxfp-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/762xf2r1zmpyk5m2jk2k51iyrz1cj7s8-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/7n5v17xplf71jkc7km6kk6midfzmd3s7-gmp-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/iz5lckcsg66r223si2gck7csk2hihj0m-binutils-wrapper-2.44' from 'https://cache.nixos.org'...
copying path '/nix/store/4s62rh5iq4n39jh159vnyhcw5vcxd4dn-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/agj742h6zh3d5xwr1z0kd83jbf466fv3-isl-0.20' from 'https://cache.nixos.org'...
copying path '/nix/store/xns8hyvcxcj38sn3zfqdyzjs0647g0hx-mpfr-4.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/yjvlpi792ihsf7n6ciwfzb4r0avsa4wd-libmpc-1.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8v97ngkcpfzgghwnnr7fsz33p2x22gy9-gcc-wrapper-14.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0i25iw4373868kjqhafvmd6pn1wwzkh3-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.93, NixOS, 25.11 (Xantusia), 25.11.20260615.d6df351`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/merikei/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/merikei/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/merikei/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/merikei/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/merikei/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/yjcffnriqddwdmd4488fzxxw77b0i93m-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jg51azacksxdmvwwyjv66kjkmxj918fl-lix-2.93.4/share`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/v20zws3a93kdngwc3fgd9c8p3jvnar6j-source`

### Notify maintainers

@malob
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
GitHub: https://github.com/NixOS/nixpkgs/issues/540536
