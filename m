From: "Ladas552" <Ladas552@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: daggerfall-unity-1.1.1
Date: Tue, 24 Feb 2026 09:50:50 +0000
Message-ID: <493611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493611
X-GitHub-Login: Ladas552
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build nixpkgs#daggerfall-unity

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322107067

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/9knw9wwsdlsxbb9rq1xkj8r0xm21aj35-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Copying '/nix/store/dwnpmwld94lm7agzvvmvfpiicp3hx8jr-daggerfall-unity.desktop/share/applications/daggerfall-unity.desktop' into '/nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/share/applications'
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1
shrinking /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/DaggerfallUnity.x86_64
shrinking /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/UnityPlayer.so
shrinking /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/DaggerfallUnity_Data/Plugins/lib_burst_generated.so
shrinking /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/DaggerfallUnity_Data/MonoBleedingEdge/x86_64/libMonoPosixHelper.so
shrinking /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/DaggerfallUnity_Data/MonoBleedingEdge/x86_64/libmonobdwgc-2.0.so
shrinking /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/UnityPlayer_s.debug
shrinking /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/LinuxPlayer_s.debug
checking for references to /build/ in /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1...
patching script interpreter paths in /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1
stripping (with command strip and flags -S -p) in  /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/bin
automatically fixing dependencies for ELF files
{'add_existing': True,
 'append_rpaths': [PosixPath('/nix/store/97wpr90s0krpq4rv9jdqbr8aavfifgd4-alsa-lib-1.2.15.1/lib:/nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib:/nix/store/bahp3kfbscm4sppvz04bdl7mv6578v3b-libxscrnsaver-1.2.5/lib:/nix/store/yg44yz7qgx4bz2q8ir0vmnwdxyf80ii0-libxcursor-1.2.3/lib:/nix/store/3swyml4agzh264a6020k0qcr9iahl1xb-libxi-1.8.2/lib:/nix/store/3q0kpfxk8kc9hzilgl3qnahyr3cpfdid-libxinerama-1.1.6/lib:/nix/store/36x79s44c0imkgdbjq8phb3pg4i5ygq2-libxrandr-1.5.5/lib:/nix/store/dg88z546ig0fvc5p963pw73ziyiip5bs-libxxf86vm-1.1.7/lib:/nix/store/1hs4pylqkjwpd64f2fj7hmzil7qsnrvc-libpulseaudio-17.0/lib:/nix/store/4zmc01syjqidn1na2h921irw5c2l06b9-libudev0-shim-1/lib:/nix/store/1il4q8s87v0p8xp1g2q8mmbswbwkj23l-vulkan-loader-1.4.341.0/lib')],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [PosixPath('/nix/store/x6kr59mlhbdayrids32q46rw5n231i5d-alsa-lib-1.2.15.1-dev/lib'),
          PosixPath('/nix/store/97wpr90s0krpq4rv9jdqbr8aavfifgd4-alsa-lib-1.2.15.1/lib'),
          PosixPath('/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/bahp3kfbscm4sppvz04bdl7mv6578v3b-libxscrnsaver-1.2.5/lib'),
          PosixPath('/nix/store/qh282gd7s1vyn3f6k0p5vxax579spbw6-xorgproto-2025.1/lib'),
          PosixPath('/nix/store/95slvq54fq3i2253cbarw474073amznp-libxcursor-1.2.3-dev/lib'),
          PosixPath('/nix/store/yg44yz7qgx4bz2q8ir0vmnwdxyf80ii0-libxcursor-1.2.3/lib'),
          PosixPath('/nix/store/84npw6vm45bid1glazws5j15ibc8nm61-libxi-1.8.2-dev/lib'),
          PosixPath('/nix/store/hppiap02zqbx9d3bh0xpzbmnp5ai2d11-libx11-1.8.12-dev/lib'),
          PosixPath('/nix/store/zdbhp4571kff54fwr71laia1p5yxw330-libx11-1.8.12/lib'),
          PosixPath('/nix/store/7cxd1fc7plwpfr1k4l9d58xv46dingpw-libxext-1.3.7-dev/lib'),
          PosixPath('/nix/store/zbhrpx2wh8cvs8k638lgrnvgjfkyn92v-libxau-1.0.12-dev/lib'),
          PosixPath('/nix/store/68c9nshhpmv29p2wpb3yyjj2f48acaf5-libxau-1.0.12/lib'),
          PosixPath('/nix/store/21fbccim7r77ppvnl0mgbwj16djx1qpa-libxext-1.3.7/lib'),
          PosixPath('/nix/store/ws6sqbvjzk69p2swppyfq3r0l8fagddl-libxfixes-6.0.2-dev/lib'),
          PosixPath('/nix/store/k90dx051py19g9yhs79l4sfwzianqpi1-libxfixes-6.0.2/lib'),
          PosixPath('/nix/store/3swyml4agzh264a6020k0qcr9iahl1xb-libxi-1.8.2/lib'),
          PosixPath('/nix/store/d1s75vvpr0027jia2nvz0yw95rj2rbrj-libxinerama-1.1.6-dev/lib'),
          PosixPath('/nix/store/3q0kpfxk8kc9hzilgl3qnahyr3cpfdid-libxinerama-1.1.6/lib'),
          PosixPath('/nix/store/7099vzf28kxxs6bnyw85fy19lgd7wiyn-libxrandr-1.5.5-dev/lib'),
          PosixPath('/nix/store/xr8bh0qk2d1jj3yvi2k8flhdal3svy0q-libxrender-0.9.12-dev/lib'),
          PosixPath('/nix/store/2gga4457ryz42kqk39s27maspnkbi41k-libxrender-0.9.12/lib'),
          PosixPath('/nix/store/36x79s44c0imkgdbjq8phb3pg4i5ygq2-libxrandr-1.5.5/lib'),
          PosixPath('/nix/store/i1icx7y6gm7md9mhxql4i0kw303139sv-libxxf86vm-1.1.7-dev/lib'),
          PosixPath('/nix/store/dg88z546ig0fvc5p963pw73ziyiip5bs-libxxf86vm-1.1.7/lib'),
          PosixPath('/nix/store/cffxahbprxska3q0q8i45vfbcixyv5bh-libpulseaudio-17.0-dev/lib'),
          PosixPath('/nix/store/6hga7ryjvv3f94lpi5d2qmsacs14ixmj-libcap-2.77-dev/lib'),
          PosixPath('/nix/store/mp5hy3xkk4kk1x3y7zfgqic7kgigvx6k-libcap-2.77-lib/lib'),
          PosixPath('/nix/store/59fpqbwnffdn2mf89nvjmj7xj8rnw2hg-libcap-2.77/lib'),
          PosixPath('/nix/store/1hs4pylqkjwpd64f2fj7hmzil7qsnrvc-libpulseaudio-17.0/lib'),
          PosixPath('/nix/store/4zmc01syjqidn1na2h921irw5c2l06b9-libudev0-shim-1/lib'),
          PosixPath('/nix/store/5vq341gkk6ydjw8zkxskg9kzq2j71zpk-vulkan-loader-1.4.341.0-dev/lib'),
          PosixPath('/nix/store/1il4q8s87v0p8xp1g2q8mmbswbwkj23l-vulkan-loader-1.4.341.0/lib')],
 'paths': [PosixPath('/nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1')],
 'preserve_origin': False,
 'recursive': True,
 'runtime_dependencies': [],
 'structured_logs': False}
setting interpreter of /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/DaggerfallUnity.x86_64
searching for dependencies of /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/DaggerfallUnity.x86_64
    UnityPlayer.so -> found: /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1
    libgcc_s.so.1 -> found: /nix/store/97rn2wpm09db8278qzjvbss9ybxhfsxf-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1:/nix/store/97rn2wpm09db8278qzjvbss9ybxhfsxf-gcc-15.2.0-libgcc/lib:/nix/store/97wpr90s0krpq4rv9jdqbr8aavfifgd4-alsa-lib-1.2.15.1/lib:/nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib:/nix/store/bahp3kfbscm4sppvz04bdl7mv6578v3b-libxscrnsaver-1.2.5/lib:/nix/store/yg44yz7qgx4bz2q8ir0vmnwdxyf80ii0-libxcursor-1.2.3/lib:/nix/store/3swyml4agzh264a6020k0qcr9iahl1xb-libxi-1.8.2/lib:/nix/store/3q0kpfxk8kc9hzilgl3qnahyr3cpfdid-libxinerama-1.1.6/lib:/nix/store/36x79s44c0imkgdbjq8phb3pg4i5ygq2-libxrandr-1.5.5/lib:/nix/store/dg88z546ig0fvc5p963pw73ziyiip5bs-libxxf86vm-1.1.7/lib:/nix/store/1hs4pylqkjwpd64f2fj7hmzil7qsnrvc-libpulseaudio-17.0/lib:/nix/store/4zmc01syjqidn1na2h921irw5c2l06b9-libudev0-shim-1/lib:/nix/store/1il4q8s87v0p8xp1g2q8mmbswbwkj23l-vulkan-loader-1.4.341.0/lib
searching for dependencies of /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/UnityPlayer.so
    libgcc_s.so.1 -> found: /nix/store/97rn2wpm09db8278qzjvbss9ybxhfsxf-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/97rn2wpm09db8278qzjvbss9ybxhfsxf-gcc-15.2.0-libgcc/lib:/nix/store/97wpr90s0krpq4rv9jdqbr8aavfifgd4-alsa-lib-1.2.15.1/lib:/nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib:/nix/store/bahp3kfbscm4sppvz04bdl7mv6578v3b-libxscrnsaver-1.2.5/lib:/nix/store/yg44yz7qgx4bz2q8ir0vmnwdxyf80ii0-libxcursor-1.2.3/lib:/nix/store/3swyml4agzh264a6020k0qcr9iahl1xb-libxi-1.8.2/lib:/nix/store/3q0kpfxk8kc9hzilgl3qnahyr3cpfdid-libxinerama-1.1.6/lib:/nix/store/36x79s44c0imkgdbjq8phb3pg4i5ygq2-libxrandr-1.5.5/lib:/nix/store/dg88z546ig0fvc5p963pw73ziyiip5bs-libxxf86vm-1.1.7/lib:/nix/store/1hs4pylqkjwpd64f2fj7hmzil7qsnrvc-libpulseaudio-17.0/lib:/nix/store/4zmc01syjqidn1na2h921irw5c2l06b9-libudev0-shim-1/lib:/nix/store/1il4q8s87v0p8xp1g2q8mmbswbwkj23l-vulkan-loader-1.4.341.0/lib
searching for dependencies of /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/UnityPlayer_s.debug
setting RPATH to: /nix/store/97wpr90s0krpq4rv9jdqbr8aavfifgd4-alsa-lib-1.2.15.1/lib:/nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib:/nix/store/bahp3kfbscm4sppvz04bdl7mv6578v3b-libxscrnsaver-1.2.5/lib:/nix/store/yg44yz7qgx4bz2q8ir0vmnwdxyf80ii0-libxcursor-1.2.3/lib:/nix/store/3swyml4agzh264a6020k0qcr9iahl1xb-libxi-1.8.2/lib:/nix/store/3q0kpfxk8kc9hzilgl3qnahyr3cpfdid-libxinerama-1.1.6/lib:/nix/store/36x79s44c0imkgdbjq8phb3pg4i5ygq2-libxrandr-1.5.5/lib:/nix/store/dg88z546ig0fvc5p963pw73ziyiip5bs-libxxf86vm-1.1.7/lib:/nix/store/1hs4pylqkjwpd64f2fj7hmzil7qsnrvc-libpulseaudio-17.0/lib:/nix/store/4zmc01syjqidn1na2h921irw5c2l06b9-libudev0-shim-1/lib:/nix/store/1il4q8s87v0p8xp1g2q8mmbswbwkj23l-vulkan-loader-1.4.341.0/lib
setting interpreter of /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/LinuxPlayer_s.debug
searching for dependencies of /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/LinuxPlayer_s.debug
setting RPATH to: /nix/store/97wpr90s0krpq4rv9jdqbr8aavfifgd4-alsa-lib-1.2.15.1/lib:/nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib:/nix/store/bahp3kfbscm4sppvz04bdl7mv6578v3b-libxscrnsaver-1.2.5/lib:/nix/store/yg44yz7qgx4bz2q8ir0vmnwdxyf80ii0-libxcursor-1.2.3/lib:/nix/store/3swyml4agzh264a6020k0qcr9iahl1xb-libxi-1.8.2/lib:/nix/store/3q0kpfxk8kc9hzilgl3qnahyr3cpfdid-libxinerama-1.1.6/lib:/nix/store/36x79s44c0imkgdbjq8phb3pg4i5ygq2-libxrandr-1.5.5/lib:/nix/store/dg88z546ig0fvc5p963pw73ziyiip5bs-libxxf86vm-1.1.7/lib:/nix/store/1hs4pylqkjwpd64f2fj7hmzil7qsnrvc-libpulseaudio-17.0/lib:/nix/store/4zmc01syjqidn1na2h921irw5c2l06b9-libudev0-shim-1/lib:/nix/store/1il4q8s87v0p8xp1g2q8mmbswbwkj23l-vulkan-loader-1.4.341.0/lib
searching for dependencies of /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/DaggerfallUnity_Data/Plugins/lib_burst_generated.so
setting RPATH to: /nix/store/97wpr90s0krpq4rv9jdqbr8aavfifgd4-alsa-lib-1.2.15.1/lib:/nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib:/nix/store/bahp3kfbscm4sppvz04bdl7mv6578v3b-libxscrnsaver-1.2.5/lib:/nix/store/yg44yz7qgx4bz2q8ir0vmnwdxyf80ii0-libxcursor-1.2.3/lib:/nix/store/3swyml4agzh264a6020k0qcr9iahl1xb-libxi-1.8.2/lib:/nix/store/3q0kpfxk8kc9hzilgl3qnahyr3cpfdid-libxinerama-1.1.6/lib:/nix/store/36x79s44c0imkgdbjq8phb3pg4i5ygq2-libxrandr-1.5.5/lib:/nix/store/dg88z546ig0fvc5p963pw73ziyiip5bs-libxxf86vm-1.1.7/lib:/nix/store/1hs4pylqkjwpd64f2fj7hmzil7qsnrvc-libpulseaudio-17.0/lib:/nix/store/4zmc01syjqidn1na2h921irw5c2l06b9-libudev0-shim-1/lib:/nix/store/1il4q8s87v0p8xp1g2q8mmbswbwkj23l-vulkan-loader-1.4.341.0/lib
searching for dependencies of /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/DaggerfallUnity_Data/MonoBleedingEdge/x86_64/libMonoPosixHelper.so
    libz.so.1 -> not found!
setting RPATH to: /nix/store/97wpr90s0krpq4rv9jdqbr8aavfifgd4-alsa-lib-1.2.15.1/lib:/nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib:/nix/store/bahp3kfbscm4sppvz04bdl7mv6578v3b-libxscrnsaver-1.2.5/lib:/nix/store/yg44yz7qgx4bz2q8ir0vmnwdxyf80ii0-libxcursor-1.2.3/lib:/nix/store/3swyml4agzh264a6020k0qcr9iahl1xb-libxi-1.8.2/lib:/nix/store/3q0kpfxk8kc9hzilgl3qnahyr3cpfdid-libxinerama-1.1.6/lib:/nix/store/36x79s44c0imkgdbjq8phb3pg4i5ygq2-libxrandr-1.5.5/lib:/nix/store/dg88z546ig0fvc5p963pw73ziyiip5bs-libxxf86vm-1.1.7/lib:/nix/store/1hs4pylqkjwpd64f2fj7hmzil7qsnrvc-libpulseaudio-17.0/lib:/nix/store/4zmc01syjqidn1na2h921irw5c2l06b9-libudev0-shim-1/lib:/nix/store/1il4q8s87v0p8xp1g2q8mmbswbwkj23l-vulkan-loader-1.4.341.0/lib
searching for dependencies of /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/DaggerfallUnity_Data/MonoBleedingEdge/x86_64/libmonobdwgc-2.0.so
    libgcc_s.so.1 -> found: /nix/store/97rn2wpm09db8278qzjvbss9ybxhfsxf-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/97rn2wpm09db8278qzjvbss9ybxhfsxf-gcc-15.2.0-libgcc/lib:/nix/store/97wpr90s0krpq4rv9jdqbr8aavfifgd4-alsa-lib-1.2.15.1/lib:/nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib:/nix/store/bahp3kfbscm4sppvz04bdl7mv6578v3b-libxscrnsaver-1.2.5/lib:/nix/store/yg44yz7qgx4bz2q8ir0vmnwdxyf80ii0-libxcursor-1.2.3/lib:/nix/store/3swyml4agzh264a6020k0qcr9iahl1xb-libxi-1.8.2/lib:/nix/store/3q0kpfxk8kc9hzilgl3qnahyr3cpfdid-libxinerama-1.1.6/lib:/nix/store/36x79s44c0imkgdbjq8phb3pg4i5ygq2-libxrandr-1.5.5/lib:/nix/store/dg88z546ig0fvc5p963pw73ziyiip5bs-libxxf86vm-1.1.7/lib:/nix/store/1hs4pylqkjwpd64f2fj7hmzil7qsnrvc-libpulseaudio-17.0/lib:/nix/store/4zmc01syjqidn1na2h921irw5c2l06b9-libudev0-shim-1/lib:/nix/store/1il4q8s87v0p8xp1g2q8mmbswbwkj23l-vulkan-loader-1.4.341.0/lib
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libz.so.1 wanted by /nix/store/rkkas9rvwgl4g10809iv4sgy2qrr7kcy-daggerfall-unity-1.1.1/DaggerfallUnity_Data/MonoBleedingEdge/x86_64/libMonoPosixHelper.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```

### Additional context

I didn't check the unfree package

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.68-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ladas552/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ladas552/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ladas552/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ladas552/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/0rg35jcbwjcim8di5d97fqvxa3mzjcqp-lix-2.95.0-pre-20260103_d387c9113c73/share`
 - nixpkgs: `/nix/store/lyf30dig75yiz0v5y8s895m5vamzv422-source`



### Notify maintainers

@l0b0 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493611
