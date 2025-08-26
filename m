From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virglrenderer: refactor; add myself as maintainer
Date: Tue, 26 Aug 2025 22:52:17 +0000
Message-ID: <432171.c3225975621@nixpkgs.nixlore.dev>
In-Reply-To: <432171@nixpkgs.nixlore.dev>
References: <432171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432171#issuecomment-3225975621
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 432171`
Commit: `accd401c6616d963ccbb42551ffb7d800e2aac98`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- mkosi-full
- mkosi-full.dist
- mkosi-full.man
- python312Packages.cot
- python312Packages.cot.dist

  :white_check_mark: 49 packages built:

- OVMFFull
- OVMFFull.fd
- colima
- crosvm
- crosvm.debug
- debos
- diffoscope
- diffoscope.dist
- diffoscope.man
- goldboot
- kata-runtime
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- lima
- lxd-lts
- multipass
- muvm
- nemu
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- qemu
- qemu.debug
- qemu.doc
- qemu.ga
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.doc
- qemu_kvm.ga
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- qtemu
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- vagrant
- virglrenderer
- virglrenderer.debug
- virt-v2v
- vmctl

---

Error logs: `x86_64-linux`

mkosi-full
<pre>  File "/nix/store/3xdk6zw7wldgi7lvrswyj9d5r846n5yb-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/_integration/setuptools.py", line 74, in _assign_version
    maybe_version = _get_version(config, force_write_version_files=True)
  File "/nix/store/3xdk6zw7wldgi7lvrswyj9d5r846n5yb-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/_get_version_impl.py", line 105, in _get_version
    parsed_version = parse_version(config)
  File "/nix/store/3xdk6zw7wldgi7lvrswyj9d5r846n5yb-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/_get_version_impl.py", line 62, in parse_version
    _read_pretended_version_for(config)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
  File "/nix/store/3xdk6zw7wldgi7lvrswyj9d5r846n5yb-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/_overrides.py", line 291, in _read_pretended_version_for
    return version.meta(tag=pretended, preformatted=True, config=config)
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3xdk6zw7wldgi7lvrswyj9d5r846n5yb-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/version.py", line 261, in meta
    parsed_version = _v.NonNormalizedVersion(tag)
  File "/nix/store/3xdk6zw7wldgi7lvrswyj9d5r846n5yb-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/_version_cls.py", line 33, in __init__
    super().__init__(version)
    ~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/b8glrq02m0qpm8jss0fd41dhm54albhb-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/version.py", line 202, in __init__
    raise InvalidVersion(f"Invalid version: {version!r}")
packaging.version.InvalidVersion: Invalid version: '25.3-unstable-2025-04-01'

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>
