From: "OscarLezcano" <OscarLezcano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.imageio: Not working on x86-64
Date: Wed, 28 Oct 2026 22:43:44 +0000
Message-ID: <580269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580269
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I am trying to use Waypaper, and it throws the error message shown in the attachment.

### Steps to reproduce

nix-shell -p python313Packages.imageio

### Minimal reproducer
```nix

```
### Expected behaviour

I expected it to install as usual.

### Screenshots

_No response_

### Relevant log output
```console
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_pillow.py::test_png_16bit - ValueError: Invalid mode for data type
FAILED tests/test_pillow_legacy.py::test_png - ValueError: Invalid mode for data type
= 2 failed, 281 passed, 4 skipped, 17 deselected, 6 xfailed, 351 warnings in 100.55s (0:01:40) =
error: Cannot build '/nix/store/8hvnxqwsyqkhzkxwviphj9l2zyw4dr07-python3.13-imageio-2.37.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/5w16dpy5lgih395znlri3vsaj4c980dy-python3.13-imageio-2.37.2-dist
         /nix/store/risf9ifi1fa23z9mn3zvf7qflx6wisk5-python3.13-imageio-2.37.2
       Last 25 log lines:
       > tests/test_tifffile.py::test_tifffile_reading_writing
       >   /build/source/tests/test_tifffile.py:86: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
       >     assert (vol[i] == im2).all()
       >
       > tests/test_tifffile.py::test_tifffile_reading_writing
       >   /build/source/tests/test_tifffile.py:105: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
       >     assert (ims[0] == im2).all()
       >
       > tests/test_tifffile.py::test_tifffile_reading_writing
       >   /build/source/tests/test_tifffile.py:122: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
       >     assert (im1 == im3).all()
       >
       > tests/test_tifffile.py::test_tifffile_reading_writing
       >   /build/source/tests/test_tifffile.py:131: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
       >     assert (im1 == im3).all()
       >
       > tests/test_tifffile_v3.py::test_planarconfig
       >   /build/source/imageio/plugins/tifffile_v3.py:224: DeprecationWarning: <tifffile.TiffWriter.write> data with shape (3, 10, 10) and dtype 'uint8' are stored as RGB with separate component planes. Future versions will store such data as MINISBLACK in separate pages by default, unless the 'photometric' and 'planarconfig' parameters are specified.
       >     self._fh.write(image, **kwargs)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_pillow.py::test_png_16bit - ValueError: Invalid mode for data type
       > FAILED tests/test_pillow_legacy.py::test_png - ValueError: Invalid mode for data type
       > = 2 failed, 281 passed, 4 skipped, 17 deselected, 6 xfailed, 351 warnings in 100.55s (0:01:40) =
       For full logs, run:
         nix-store -l /nix/store/8hvnxqwsyqkhzkxwviphj9l2zyw4dr07-python3.13-imageio-2.37.2.drv
```### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.05 (Yarara), 26.05.13050.08d3a97586f6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"home-manager-26.05.tar.gz, nixos-26.05"`
 - nixpkgs: `/nix/store/3cpzppq64h5dxgi27zvvnsr7m6xi9xlg-nixos-26.05/nixos`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580269
