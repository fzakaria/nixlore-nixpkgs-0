From: "SavageAUS" <SavageAUS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Davinci-Resolve: Signal: 11 (SEGV)
Date: Mon, 09 Mar 2026 07:21:01 +0000
Message-ID: <498150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498150
X-GitHub-Login: SavageAUS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Davinci Resolve unable to launch on NixOS unstable with Plasma desktop.


### Steps to reproduce

Install Nixos Kde desktop
Install Davinci-Resolve
Test

### Expected behaviour

Davinci resolve should launch

### Screenshots

_No response_

### Relevant log output

```console
PID: 5157 (resolve)
           UID: 1000 (shane)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Mon 2026-03-09 17:44:56 ACDT (7s ago)
  Command Line: /nix/store/l7qpclpciwpgn5l8hilww3jqn0crcy44-davinci-resolve-20.3.2/bin/resolve
    Executable: /nix/store/l7qpclpciwpgn5l8hilww3jqn0crcy44-davinci-resolve-20.3.2/bin/resolve
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-davinci\x2dresolve@a31fd048f8e043bca6885d948dcbd417.service
          Unit: user@1000.service
     User Unit: app-davinci\x2dresolve@a31fd048f8e043bca6885d948dcbd417.service
         Slice: user-1000.slice
     Owner UID: 1000 (shane)
       Boot ID: 508aa279d31840e3b19fd9e486d6df30
    Machine ID: 2d777f58f1284919b72f858be4169c38
      Hostname: nixos
       Storage: /var/lib/systemd/coredump/core.resolve.1000.508aa279d31840e3b19fd9e486d6df30.5157.1773040496000000.zst (present)
  Size on Disk: 314.2M
       Message: Process 5157 (resolve) of user 1000 dumped core.
                
                Module /nix/store/l7qpclpciwpgn5l8hilww3jqn0crcy44-davinci-resolve-20.3.2/bin/resolve without build-id.
                Module /nix/store/ihpdbhy4rfxaixiamyb588zfc3vj19al-gcc-15.2.0-lib/lib/libstdc++.so.6.0.34 without build-id.
                Module /nix/store/n9jq6ks3q2kkzw3davzgpsvmpb8v6siy-freetype-2.13.3/lib/libfreetype.so.6.20.2 without build-id.
                Module /nix/store/nqx5zb6fl85lvz2mbs2rryjf8p8bhi43-fontconfig-2.17.1-lib/lib/libfontconfig.so.1.16.1 without build-id.
                Module /nix/store/ihpdbhy4rfxaixiamyb588zfc3vj19al-gcc-15.2.0-lib/lib/libatomic.so.1.2.0 without build-id.
                Module /nix/store/m5z0dbcz2y7r0f3rill6z02msz9b46if-libxcb-1.17.0/lib/libxcb-xkb.so.1.0.0 without build-id.
                Module /nix/store/ans4y7j70iwwa1xvck2vjzzi2iknx4h1-expat-2.7.4/lib/libexpat.so.1.11.2 without build-id.
                Module /nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib/libGLdispatch.so.0.0.0 without build-id.
                Module /nix/store/m5z0dbcz2y7r0f3rill6z02msz9b46if-libxcb-1.17.0/lib/libxcb.so.1.1.0 without build-id.
                Module /nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib/libGLX.so.0.0.0 without build-id.
                Module /nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib/libOpenGL.so.0.0.0 without build-id.
                Module /nix/store/k1gvr4prs9736r1lhqyy1plxrrvv9b4m-libxkbcommon-1.11.0/lib/libxkbcommon.so.0.11.0 without build-id.
                Module /nix/store/g93whx8466047n5r84vd2cyaqxbx5i5i-libxcrypt-4.5.2/lib/libcrypt.so.2.0.0 without build-id.
                Module /nix/store/m5z0dbcz2y7r0f3rill6z02msz9b46if-libxcb-1.17.0/lib/libxcb-render.so.0.0.0 without build-id.
                Module /nix/store/ydpw9xwv0j5v8swa6wlz1ag2p19635mi-bzip2-1.0.8/lib/libbz2.so.1.0.8 without build-id.
                Module /nix/store/2gga4457ryz42kqk39s27maspnkbi41k-libxrender-0.9.12/lib/libXrender.so.1.3.0 without build-id.
                Module /nix/store/97rn2wpm09db8278qzjvbss9ybxhfsxf-gcc-15.2.0-libgcc/lib/libgcc_s.so.1 without build-id.
                Module /nix/store/dw8x32x6jgfgmkk8qinjns502qmscld1-ocl-icd-2.3.4/lib/libOpenCL.so.1.0.0 without build-id.
                Module /nix/store/m5z0dbcz2y7r0f3rill6z02msz9b46if-libxcb-1.17.0/lib/libxcb-shm.so.0.0.0 without build-id.
                Module /nix/store/igch5sk00ixh89z1n2s8garg93fc6xh7-apr-util-1.6.3/lib/libaprutil-1.so.0.6.3 without build-id.
                Module /nix/store/zdbhp4571kff54fwr71laia1p5yxw330-libx11-1.8.12/lib/libX11.so.6.4.0 without build-id.
                Module /nix/store/vl8jkqpr0l3fac3cxiy4nwc5paiww1lv-zlib-1.3.1/lib/libz.so.1.3.1 without build-id.
                Module /nix/store/k1gvr4prs9736r1lhqyy1plxrrvv9b4m-libxkbcommon-1.11.0/lib/libxkbcommon-x11.so.0.11.0 without build-id.
                Module /nix/store/6r0krhrml6hz987s40kbqczq5923i7ix-librsvg-2.61.3/lib/librsvg-2.so.2.61.3 without build-id.
                Module /nix/store/khd9yb8b0npl5x98y7d5l102v0wp600l-xz-5.8.2/lib/liblzma.so.5.8.2 without build-id.
                Module /nix/store/21fbccim7r77ppvnl0mgbwj16djx1qpa-libxext-1.3.7/lib/libXext.so.6.4.0 without build-id.
                Module /nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib/libGL.so.1.7.0 without build-id.
                Module /nix/store/bw260qpb95b4md3nffd0cmrinxqdwfwh-glu-9.0.3/lib/libGLU.so.1.3.1 without build-id.
                Module /nix/store/5xvlm1fdqklyjc10rkcwg5m2kn4ka1m6-libice-1.1.2/lib/libICE.so.6.3.0 without build-id.
                Module /nix/store/p9h8sdhy5mck20f7rs7i2yx45c6nv87w-libsm-1.2.6/lib/libSM.so.6.0.1 without build-id.
                Module /nix/store/dg88z546ig0fvc5p963pw73ziyiip5bs-libxxf86vm-1.1.7/lib/libXxf86vm.so.1.0.0 without build-id.
                Module libnuma.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libdrm.so.2 without build-id.
                Module libzstd.so.1 without build-id.
                Module libamd_comgr.so.3 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module liborc-0.4.so.0 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libgsttag-1.0.so.0 without build-id.
                Module libgstaudio-1.0.so.0 without build-id.
                Module libgstvideo-1.0.so.0 without build-id.
                Module libgstbase-1.0.so.0 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libthai.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libpng16.so.16 without build-id.
                Module libselinux.so.1 without build-id.
                Module libOpenEXRCore.so.32 without build-id.
                Module libgstpbutils-1.0.so.0 without build-id.
                Module libgstrtp-1.0.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libxml2.so.16 without build-id.
                Module libdav1d.so.7 without build-id.
                Module libc++abi.so.1 without build-id.
                Module libc++.so.1 without build-id.
                Module libopencv_core.so.409 without build-id.
                Module libopencv_imgproc.so.409 without build-id.
                Module libopencv_imgcodecs.so.409 without build-id.
                Module libopencv_flann.so.409 without build-id.
                Module libopencv_features2d.so.409 without build-id.
                Module libopencv_dnn.so.409 without build-id.
                Module libopencv_calib3d.so.409 without build-id.
                Module libopencv_video.so.409 without build-id.
                Module libQt5Widgets.so.5 without build-id.
                Module libQt5Core.so.5 without build-id.
                Module libQt5Gui.so.5 without build-id.
                Module libQt5Network.so.5 without build-id.
                Module libOpenEXR.so.32 without build-id.
                Module libIlmThread.so.32 without build-id.
                Module libIex.so.32 without build-id.
                Module libImath.so.29 without build-id.
                Module libdavcloudclient.so without build-id.
                Module libSMDK-Linux-x64.so.4.24 without build-id.
                Module libQtSingleApplication.so without build-id.
                Module libmp3lame.so without build-id.
                Module libswscale.so.7 without build-id.
                Module libavcodec.so.60 without build-id.
                Module libavformat.so.60 without build-id.
                Module libBMDBackup.so without build-id.
                Module libMXF.so without build-id.
                Module libsoxr.so.0 without build-id.
                Module libOpenColorIO.so.2.4 without build-id.
                Module libceres.so.4 without build-id.
                Module liblog4cxx.so.10 without build-id.
                Module libxdot.so.4 without build-id.
                Module libpathplan.so.4 without build-id.
                Module libgvc.so.6 without build-id.
                Module libcgraph.so.6 without build-id.
                Module libcdt.so.5 without build-id.
                Module libgstwebrtc-1.0.so.0 without build-id.
                Module libgstsdp-1.0.so.0 without build-id.
                Module libgstreamer-1.0.so.0 without build-id.
                Module libopencv_videoio.so.409 without build-id.
                Module libopencv_highgui.so.409 without build-id.
                Module libopencv_ximgproc.so.409 without build-id.
                Module libopencv_optflow.so.409 without build-id.
                Module libopencv_objdetect.so.409 without build-id.
                Module libopencv_ml.so.409 without build-id.
                Module libtbbmalloc_proxy.so.2 without build-id.
                Module libtbbmalloc.so.2 without build-id.
                Module libluajit-5.1.so.2 without build-id.
                Module fusionscript.so without build-id.
                Module libQt5PrintSupport.so.5 without build-id.
                Module libQt5Charts.so.5 without build-id.
                Module libQt5OpenGL.so.5 without build-id.
                Module libQt5XmlPatterns.so.5 without build-id.
                Module libQt5Xml.so.5 without build-id.
                Module libQt5WebSockets.so.5 without build-id.
                Module libQt5Svg.so.5 without build-id.
                Module libQt5Sql.so.5 without build-id.
                Module libQt5Multimedia.so.5 without build-id.
                Module libQt5DBus.so.5 without build-id.
                Module libQt5Concurrent.so.5 without build-id.
                Module libBMDDavUI.so without build-id.
                Module libgpudetect.so without build-id.
                Module libddm.so without build-id.
                Stack trace of thread 5157:
                #0  0x00007f615feda708 _ZNSt10filesystem7__cxx114path14_M_split_cmptsEv (libProResRAW.so + 0xda708)
                #1  0x00007f6114e37dac _GLOBAL__sub_I_amd_xdna_driver.cpp (libhsa-runtime64.so.1 + 0x37dac)
                #2  0x00007f61915464bf call_init (/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/ld-linux-x86-64.so.2 + 0x64bf)
                #3  0x00007f619154659d _dl_init (/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/ld-linux-x86-64.so.2 + 0x659d)
                #4  0x00007f619154252d _dl_catch_exception (/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/ld-linux-x86-64.so.2 + 0x252d)
                #5  0x00007f619154d979 dl_open_worker (/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/ld-linux-x86-64.so.2 + 0xd979)
                #6  0x00007f6191542486 _dl_catch_exception (/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/ld-linux-x86-64.so.2 + 0x2486)
                #7  0x00007f619154ddba _dl_open (/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/ld-linux-x86-64.so.2 + 0xddba)
                #8  0x00007f6155c99b24 dlopen_doit (/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6 + 0x99b24)
                #9  0x00007f6191542486 _dl_catch_exception (/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/ld-linux-x86-64.so.2 + 0x2486)
                #10 0x00007f61915425d9 _dl_catch_error (/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/ld-linux-x86-64.so.2 + 0x25d9)
                #11 0x00007f6155c99593 _dlerror_run (/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6 + 0x99593)
                #12 0x00007f6155c99beb dlopen@GLIBC_2.2.5 (/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6 + 0x99beb)
                #13 0x00007f616f2501b7 _open_driver (/nix/store/dw8x32x6jgfgmkk8qinjns502qmscld1-ocl-icd-2.3.4/lib/libOpenCL.so.1.0.0 + 0x71b7)
                #14 0x00007f616f2506a6 _initClIcd_real (/nix/store/dw8x32x6jgfgmkk8qinjns502qmscld1-ocl-icd-2.3.4/lib/libOpenCL.so.1.0.0 + 0x76a6)
                #15 0x00007f616f25304c clGetPlatformIDs (/nix/store/dw8x32x6jgfgmkk8qinjns502qmscld1-ocl-icd-2.3.4/lib/libOpenCL.so.1.0.0 + 0xa04c)
                #16 0x00007f61914f40d7 n/a (libgpudetect.so + 0x460d7)
                #17 0x00007f61914ee4bf n/a (libgpudetect.so + 0x404bf)
                #18 0x00007f61914fb877 n/a (libgpudetect.so + 0x4d877)
                #19 0x00007f61914b9626 n/a (libgpudetect.so + 0xb626)
                #20 0x00007f61914b91c4 n/a (libgpudetect.so + 0xb1c4)
                #21 0x0000000003501fa9 n/a (/nix/store/l7qpclpciwpgn5l8hilww3jqn0crcy44-davinci-resolve-20.3.2/bin/resolve + 0x3102fa9)
                #22 0x00000000034fbe6e n/a (/nix/store/l7qpclpciwpgn5l8hilww3jqn0crcy44-davinci-resolve-20.3.2/bin/resolve + 0x30fce6e)
                #23 0x00007f6155c2b285 __libc_start_call_main (/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6 + 0x2b285)
                #24 0x00007f6155c2b338 __libc_start_main@@GLIBC_2.34 (/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6 + 0x2b338)
                #25 0x00000000034fa79e n/a (/nix/store/l7qpclpciwpgn5l8hilww3jqn0crcy44-davinci-resolve-20.3.2/bin/resolve + 0x30fb79e)
                ELF object binary architecture: AMD x86-64
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.6, NixOS, 26.05 (Yarara), 26.05.20260306.aca4d95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/3x925rhb3gjikmqkyqigjcdfqm1hsn6a-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498150
