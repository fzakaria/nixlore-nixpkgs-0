From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyling-square: fix build, cleanup
Date: Tue, 26 Aug 2025 14:19:52 +0000
Message-ID: <437122.c3224378672@nixpkgs.nixlore.dev>
In-Reply-To: <437122@nixpkgs.nixlore.dev>
References: <437122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437122#issuecomment-3224378672
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437122`
Commit: `266993049e3d653870377e37549f422b4443b01d`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- pyocd (python313Packages.pyocd)
- pyocd.dist (python313Packages.pyocd.dist)
- python312Packages.pyocd
- python312Packages.pyocd-pemicro
- python312Packages.pyocd-pemicro.dist
- python312Packages.pyocd.dist
- python312Packages.spsdk
- python312Packages.spsdk-pyocd
- python312Packages.spsdk-pyocd.dist
- python312Packages.spsdk.dist
- python313Packages.pyocd-pemicro
- python313Packages.pyocd-pemicro.dist
- python313Packages.spsdk
- python313Packages.spsdk-pyocd
- python313Packages.spsdk-pyocd.dist
- python313Packages.spsdk.dist

  :white_check_mark: 4 packages built:

- python312Packages.pylink-square
- python312Packages.pylink-square.dist
- python313Packages.pylink-square
- python313Packages.pylink-square.dist

---

Error logs: `x86_64-linux`

pyocd
<pre>applying patch /nix/store/9n0fq2kkjcyqcdl5gx1ijhbm2sg2nrn9-libusb-package-optional.patch
patching file pyocd/probe/picoprobe.py
Hunk #1 FAILED at 18.
Hunk #2 FAILED at 108.
2 out of 2 hunks FAILED -- saving rejects to file pyocd/probe/picoprobe.py.rej
patching file pyocd/probe/pydapaccess/interface/pyusb_backend.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
4 out of 4 hunks ignored -- saving rejects to file pyocd/probe/pydapaccess/interface/pyusb_backend.py.rej
patching file pyocd/probe/pydapaccess/interface/pyusb_v2_backend.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
4 out of 4 hunks ignored -- saving rejects to file pyocd/probe/pydapaccess/interface/pyusb_v2_backend.py.rej
patching file pyocd/probe/stlink/usb.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file pyocd/probe/stlink/usb.py.rej</pre>
