From: "joeljosephreji" <joeljosephreji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libfm-qt
Date: Thu, 23 Oct 2025 15:45:29 +0000
Message-ID: <454947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454947
X-GitHub-Login: joeljosephreji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build fails when nixos-rebuild (dependency of lxqt.lxqt-archiver), cache is also not available

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310353781

### Relevant log output
```console
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/xpa9v8fr5km2vny33sxhivygq69c0bii-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/7s9fq93d858w87mkkqgjljf1ip50iznb-libfm-qt-2.2.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/7s9fq93d858w87mkkqgjljf1ip50iznb-libfm-qt-2.2.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/7s9fq93d858w87mkkqgjljf1ip50iznb-libfm-qt-2.2.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/7s9fq93d858w87mkkqgjljf1ip50iznb-libfm-qt-2.2.0/share/doc/libfm-qt -DCMAKE_INSTALL_INFODIR=/nix/store/7s9fq93d858w87mkkqgjljf1ip50iznb-libfm-qt-2.2.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/7s9fq93d858w87mkkqgjljf1ip50iznb-libfm-qt-2.2.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/7s9fq93d858w87mkkqgjljf1ip50iznb-libfm-qt-2.2.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/7s9fq93d858w87mkkqgjljf1ip50iznb-libfm-qt-2.2.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/7s9fq93d858w87mkkqgjljf1ip50iznb-libfm-qt-2.2.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/7s9fq93d858w87mkkqgjljf1ip50iznb-libfm-qt-2.2.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/7s9fq93d858w87mkkqgjljf1ip50iznb-libfm-qt-2.2.0 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/qld4r900hwnf2qq2pl6v1811zgpj4i51-qttools-6.10.0 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/qld4r900hwnf2qq2pl6v1811zgpj4i51-qttools-6.10.0 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/qld4r900hwnf2qq2pl6v1811zgpj4i51-qttools-6.10.0 -DLXQT_LIBRARY_NAME=lxqt -DLXQT_SHARE_DIR=/nix/store/7s9fq93d858w87mkkqgjljf1ip50iznb-libfm-qt-2.2.0/share/lxqt -DLXQT_TRANSLATIONS_DIR=/nix/store/7s9fq93d858w87mkkqgjljf1ip50iznb-libfm-qt-2.2.0/share/lxqt/translations -DLXQT_GRAPHICS_DIR=/nix/store/7s9fq93d858w87mkkqgjljf1ip50iznb-libfm-qt-2.2.0/share/lxqt/graphics -DLXQT_ETC_XDG_DIR=/nix/store/7s9fq93d858w87mkkqgjljf1ip50iznb-libfm-qt-2.2.0/etc/xdg -DLXQT_DATA_DIR=/nix/store/7s9fq93d858w87mkkqgjljf1ip50iznb-libfm-qt-2.2.0/share -DLXQT_RELATIVE_SHARE_DIR=lxqt -DLXQT_RELATIVE_SHARE_TRANSLATIONS_DIR=lxqt/translations
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/as2rg79vk4z7frb7hy27nmadc3fp1a4j-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/icyb0ffm7i4sajzphnf818firkqlx71h-vulkan-headers-1.4.328.0/include
-- Found PkgConfig: /nix/store/0skggkamysbh0ksc3582lb69wzrpabcg-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'glib-2.0'
--   Found glib-2.0, version 2.84.4
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for module 'gio-unix-2.0'
--   Found gio-unix-2.0, version 2.84.4
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Found GLIB: /nix/store/ly2cp9lbsbds7qkn04098svwc5m64yvv-glib-2.84.4-dev/include/glib-2.0;/nix/store/4z66ad4phbjkmkb8h0cyr6pls8q9l84a-glib-2.84.4/lib/glib-2.0/include (found suitable version "2.84.4", minimum required is "2.50.0")
-- Checking for module 'libmenu-cache'
--   Found libmenu-cache, version 1.1.1
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Found MenuCache: /nix/store/5vqdaj2ks52gglq4acy0v2yyijivsh1d-menu-cache-1.1.1/lib/libmenu-cache.so;/nix/store/4z66ad4phbjkmkb8h0cyr6pls8q9l84a-glib-2.84.4/lib/libglib-2.0.so (found suitable version "1.1.1", minimum required is "1.1.0")
-- Checking for module 'libexif'
--   Found libexif, version 0.6.25
-- Found Exif: /nix/store/apwyiayg7nqqc5fdkg459ki3zvz10h1v-libexif-0.6.25/lib/libexif.so (found version "0.6.25")
-- Found XCB_XCB: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb.so (found version "1.17.0")
-- Found XCB_RENDER: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-render.so (found version "1.17.0")
-- Found XCB_SHAPE: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-shape.so (found version "1.17.0")
-- Found XCB_XFIXES: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-xfixes.so (found version "1.17.0")
-- Found XCB_SHM: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-shm.so (found version "1.17.0")
-- Found XCB_ATOM: /nix/store/qdnyhgch6x1k7x48rhwwmp33f77cms8n-libxcb-util-0.4.1/lib/libxcb-util.so (found version "0.4.1")
-- Found XCB_AUX: /nix/store/qdnyhgch6x1k7x48rhwwmp33f77cms8n-libxcb-util-0.4.1/lib/libxcb-util.so (found version "0.4.1")
-- Found XCB_COMPOSITE: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-composite.so (found version "1.17.0")
-- Found XCB_CURSOR: /nix/store/j0x4kjyp19ididk19fxsvjdwh5zdv75b-libxcb-cursor-0.1.6/lib/libxcb-cursor.so (found version "0.1.6")
-- Found XCB_DAMAGE: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-damage.so (found version "1.17.0")
-- Found XCB_DPMS: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-dpms.so (found version "1.17.0")
-- Found XCB_DRI2: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-dri2.so (found version "1.17.0")
-- Found XCB_DRI3: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-dri3.so (found version "1.17.0")
-- Found XCB_EVENT: /nix/store/qdnyhgch6x1k7x48rhwwmp33f77cms8n-libxcb-util-0.4.1/lib/libxcb-util.so (found version "0.4.1")
-- Found XCB_EWMH: /nix/store/vznydnw822k6yc90ib3yhabizpjvqw9g-libxcb-wm-0.4.2/lib/libxcb-ewmh.so (found version "0.4.2")
-- Found XCB_GLX: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-glx.so (found version "1.17.0")
-- Found XCB_ICCCM: /nix/store/vznydnw822k6yc90ib3yhabizpjvqw9g-libxcb-wm-0.4.2/lib/libxcb-icccm.so (found version "0.4.2")
-- Found XCB_IMAGE: /nix/store/sf8w62wmcsbidp27wz3d35yy4f4bqwdj-libxcb-image-0.4.1/lib/libxcb-image.so (found version "0.4.1")
-- Found XCB_KEYSYMS: /nix/store/xc075n61qqsl0hh7ppc06y5sjs8llv9l-libxcb-keysyms-0.4.1/lib/libxcb-keysyms.so (found version "0.4.1")
-- Found XCB_PRESENT: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-present.so (found version "1.17.0")
-- Found XCB_RANDR: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-randr.so (found version "1.17.0")
-- Found XCB_RECORD: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-record.so (found version "1.17.0")
-- Found XCB_RENDERUTIL: /nix/store/s66a5gaflf2kvys2aa0hwfvzdhhndky6-libxcb-render-util-0.3.10/lib/libxcb-render-util.so (found version "0.3.10")
-- Found XCB_RES: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-res.so (found version "1.17.0")
-- Found XCB_SCREENSAVER: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-screensaver.so (found version "1.17.0")
-- Found XCB_SYNC: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-sync.so (found version "1.17.0")
-- Found XCB_UTIL: /nix/store/qdnyhgch6x1k7x48rhwwmp33f77cms8n-libxcb-util-0.4.1/lib/libxcb-util.so (found version "0.4.1")
-- Could NOT find XCB_XEVIE (missing: XCB_XEVIE_LIBRARY) (found version "")
-- Found XCB_XF86DRI: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-xf86dri.so (found version "1.17.0")
-- Found XCB_XINERAMA: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-xinerama.so (found version "1.17.0")
-- Found XCB_XINPUT: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-xinput.so (found version "1.17.0")
-- Found XCB_XKB: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-xkb.so (found version "1.17.0")
-- Could NOT find XCB_XPRINT (missing: XCB_XPRINT_LIBRARY) (found version "")
-- Found XCB_XTEST: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-xtest.so (found version "1.17.0")
-- Found XCB_XV: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-xv.so (found version "1.17.0")
-- Found XCB_XVMC: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-xvmc.so (found version "1.17.0")
-- Found XCB: /nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-render.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-shape.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-xfixes.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-shm.so;/nix/store/qdnyhgch6x1k7x48rhwwmp33f77cms8n-libxcb-util-0.4.1/lib/libxcb-util.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-composite.so;/nix/store/j0x4kjyp19ididk19fxsvjdwh5zdv75b-libxcb-cursor-0.1.6/lib/libxcb-cursor.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-damage.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-dpms.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-dri2.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-dri3.so;/nix/store/vznydnw822k6yc90ib3yhabizpjvqw9g-libxcb-wm-0.4.2/lib/libxcb-ewmh.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-glx.so;/nix/store/vznydnw822k6yc90ib3yhabizpjvqw9g-libxcb-wm-0.4.2/lib/libxcb-icccm.so;/nix/store/sf8w62wmcsbidp27wz3d35yy4f4bqwdj-libxcb-image-0.4.1/lib/libxcb-image.so;/nix/store/xc075n61qqsl0hh7ppc06y5sjs8llv9l-libxcb-keysyms-0.4.1/lib/libxcb-keysyms.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-present.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-randr.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-record.so;/nix/store/s66a5gaflf2kvys2aa0hwfvzdhhndky6-libxcb-render-util-0.3.10/lib/libxcb-render-util.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-res.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-screensaver.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-sync.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-xf86dri.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-xinerama.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-xinput.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-xkb.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-xtest.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-xv.so;/nix/store/cwlpvpbqfnc6hrjplk32y9alscragn21-libxcb-1.17.0/lib/libxcb-xvmc.so (found version "1.17.0")
-- Building libfm-qt with Qt 6.10.0
-- Found Perl: /nix/store/kifsc9q6vlw01ic5nyk1gipnvmy1iij2-perl-5.40.0/bin/perl (found version "5.40.0")
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
-- Configuring done (6.4s)
-- Generating done (0.3s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    LXQT_DATA_DIR
    LXQT_ETC_XDG_DIR
    LXQT_GRAPHICS_DIR
    LXQT_LIBRARY_NAME
    LXQT_RELATIVE_SHARE_DIR
    LXQT_RELATIVE_SHARE_TRANSLATIONS_DIR
    LXQT_SHARE_DIR
    LXQT_TRANSLATIONS_DIR


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j2 SHELL=/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash
[  0%] Built target fm-qt6_autogen_timestamp_deps
[  1%] Automatic MOC and UIC for target fm-qt6
[  1%] Built target fm-qt6_autogen
[  2%] Generating libfm-qt_zh_TW.qm
[  2%] Generating libfm-qt_ar.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_ar.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
Updating '/build/source/build/src/libfm-qt_zh_TW.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
[  3%] Generating libfm-qt_arn.qm
[  3%] Generating libfm-qt_ast.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_arn.qm'...
    Generated 0 translation(s) (0 finished and 0 unfinished)
    Ignored 316 untranslated source text(s)
Updating '/build/source/build/src/libfm-qt_ast.qm'...
    Generated 0 translation(s) (0 finished and 0 unfinished)
    Ignored 316 untranslated source text(s)
[  4%] Generating libfm-qt_bg.qm
[  5%] Generating libfm-qt_ca.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_ca.qm'...
Updating '/build/source/build/src/libfm-qt_bg.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
    Generated 316 translation(s) (316 finished and 0 unfinished)
[  5%] Generating libfm-qt_cs.qm
[  6%] Generating libfm-qt_cy.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_cs.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
Updating '/build/source/build/src/libfm-qt_cy.qm'...
    Generated 251 translation(s) (251 finished and 0 unfinished)
    Ignored 65 untranslated source text(s)
[  7%] Generating libfm-qt_da.qm
[  7%] Generating libfm-qt_de.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_de.qm'...
Updating '/build/source/build/src/libfm-qt_da.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
    Generated 316 translation(s) (316 finished and 0 unfinished)
[  8%] Generating libfm-qt_el.qm
[  8%] Generating libfm-qt_en_GB.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_el.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
Updating '/build/source/build/src/libfm-qt_en_GB.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
[  9%] Generating libfm-qt_es.qm
[ 10%] Generating libfm-qt_et.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_es.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_et.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
[ 10%] Generating libfm-qt_eu.qm
[ 11%] Generating libfm-qt_fi.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_eu.qm'...
    Generated 284 translation(s) (284 finished and 0 unfinished)
    Ignored 32 untranslated source text(s)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_fi.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
[ 12%] Generating libfm-qt_fr.qm
[ 12%] Generating libfm-qt_fur.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_fr.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_fur.qm'...
    Generated 160 translation(s) (138 finished and 22 unfinished)
    Ignored 156 untranslated source text(s)
[ 13%] Generating libfm-qt_gl.qm
[ 13%] Generating libfm-qt_he.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_gl.qm'...
    Generated 313 translation(s) (313 finished and 0 unfinished)
    Ignored 3 untranslated source text(s)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_he.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
[ 14%] Generating libfm-qt_hi.qm
[ 15%] Generating libfm-qt_hr.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_hi.qm'...
    Generated 46 translation(s) (42 finished and 4 unfinished)
    Ignored 270 untranslated source text(s)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_hr.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
[ 15%] Generating libfm-qt_hu.qm
[ 16%] Generating libfm-qt_id.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_hu.qm'...
    Generated 316 translation(s) (315 finished and 1 unfinished)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_id.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
[ 17%] Generating libfm-qt_ie.qm
[ 17%] Generating libfm-qt_it.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_ie.qm'...
    Generated 156 translation(s) (149 finished and 7 unfinished)
    Ignored 160 untranslated source text(s)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_it.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
[ 18%] Generating libfm-qt_ja.qm
[ 18%] Generating libfm-qt_ka.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_ja.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_ka.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
[ 19%] Generating libfm-qt_kab.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 20%] Generating libfm-qt_kk.qm
Updating '/build/source/build/src/libfm-qt_kab.qm'...
    Generated 5 translation(s) (5 finished and 0 unfinished)
    Ignored 311 untranslated source text(s)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 20%] Generating libfm-qt_ko.qm
Updating '/build/source/build/src/libfm-qt_kk.qm'...
    Generated 49 translation(s) (38 finished and 11 unfinished)
    Ignored 267 untranslated source text(s)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_ko.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
[ 21%] Generating libfm-qt_lg.qm
[ 22%] Generating libfm-qt_lt.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_lg.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 22%] Generating libfm-qt_lv.qm
Updating '/build/source/build/src/libfm-qt_lt.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 23%] Generating libfm-qt_nb_NO.qm
Updating '/build/source/build/src/libfm-qt_lv.qm'...
    Generated 312 translation(s) (311 finished and 1 unfinished)
    Ignored 4 untranslated source text(s)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 24%] Generating libfm-qt_nl.qm
Updating '/build/source/build/src/libfm-qt_nb_NO.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 24%] Generating libfm-qt_or.qm
Updating '/build/source/build/src/libfm-qt_nl.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_or.qm'...
    Generated 0 translation(s) (0 finished and 0 unfinished)
    Ignored 316 untranslated source text(s)
[ 25%] Generating libfm-qt_pa.qm
[ 25%] Generating libfm-qt_pl.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_pa.qm'...
    Generated 302 translation(s) (302 finished and 0 unfinished)
    Ignored 14 untranslated source text(s)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_pl.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
[ 26%] Generating libfm-qt_pt.qm
[ 27%] Generating libfm-qt_pt_BR.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_pt.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_pt_BR.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
[ 27%] Generating libfm-qt_ru.qm
[ 28%] Generating libfm-qt_si.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_ru.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_si.qm'...
    Generated 315 translation(s) (315 finished and 0 unfinished)
    Ignored 1 untranslated source text(s)
[ 29%] Generating libfm-qt_sk.qm
[ 29%] Generating libfm-qt_sl.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_sk.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_sl.qm'...
    Generated 71 translation(s) (51 finished and 20 unfinished)
    Ignored 245 untranslated source text(s)
[ 30%] Generating libfm-qt_tr.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 30%] Generating libfm-qt_uk.qm
Updating '/build/source/build/src/libfm-qt_tr.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 31%] Generating libfm-qt_zh_CN.qm
Updating '/build/source/build/src/libfm-qt_uk.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/build/src/libfm-qt_zh_CN.qm'...
    Generated 316 translation(s) (316 finished and 0 unfinished)
[ 32%] Building CXX object src/CMakeFiles/fm-qt6.dir/fm-qt6_autogen/mocs_compilation.cpp.o
[ 33%] Building C object src/CMakeFiles/fm-qt6.dir/core/vfs/fm-file.c.o
[ 33%] Building C object src/CMakeFiles/fm-qt6.dir/core/vfs/fm-xml-file.c.o
[ 34%] Building C object src/CMakeFiles/fm-qt6.dir/core/vfs/vfs-menu.c.o
In file included from /build/source/build/src/fm-qt6_autogen/EWIEGA46WW/moc_filedialoghelper.cpp:9,
                 from /build/source/build/src/fm-qt6_autogen/mocs_compilation.cpp:33:
/build/source/build/src/fm-qt6_autogen/EWIEGA46WW/../../../../src/filedialoghelper.h:5:10: fatal error: qpa/qplatformdialoghelper.h: No such file or directory
    5 | #include <qpa/qplatformdialoghelper.h> // this private header is subject to changes
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [src/CMakeFiles/fm-qt6.dir/build.make:278: src/CMakeFiles/fm-qt6.dir/fm-qt6_autogen/mocs_compilation.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:157: src/CMakeFiles/fm-qt6.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
### Additional context

_No response_

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/87ds8jf53m7n8xscxgkfgwcc8dyj1qki-stdenv-linux
copying path '/nix/store/87ds8jf53m7n8xscxgkfgwcc8dyj1qki-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.3, NixOS, 25.11 (Xantusia), 25.11.20251022.01f116e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/7agp54mgffm9m1wc1kgmkm37pvy18qhf-source`

### Notify maintainers

@romildo
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454947
