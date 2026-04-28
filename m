From: "GnomedDev" <GnomedDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: appstream
Date: Tue, 28 Apr 2026 21:46:21 +0000
Message-ID: <514566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514566
X-GitHub-Login: GnomedDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

On an aarch64-darwin platform, use the following command with flakes enabled: `nix build github:NixOS/nixpkgs#appstream`



### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

Hydra times out when searching for appstream.aarch64-darwin

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7kbwqdbh8d1ywhnan0phisc26nrjkhi3-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/kd6lbl66v5bv2ap05cbn8k9lzlycaf17-fix-paths.patch
patching file meson.build
Hunk #1 succeeded at 193 (offset 22 lines).
applying patch /nix/store/4rr6hbvq379yv307jd58dsq5ssk14hsa-installed-tests-path.patch
patching file meson_options.txt
Hunk #1 succeeded at 48 with fuzz 2 (offset 4 lines).
patching file tests/installed-tests/meson.build
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/mlkzrfsmp3nn5bazb0njaqzkpm2npww7-appstream-1.1.2 --libdir=/nix/store/mlkzrfsmp3nn5bazb0njaqzkpm2npww7-appstream-1.1.2/lib --libexecdir=/nix/store/mlkzrfsmp3nn5bazb0njaqzkpm2npww7-appstream-1.1.2/libexec --bindir=/nix/store/mlkzrfsmp3nn5bazb0njaqzkpm2npww7-appstream-1.1.2/bin --sbindir=/nix/store/mlkzrfsmp3nn5bazb0njaqzkpm2npww7-appstream-1.1.2/sbin --includedir=/nix/store/67l92bqbwkv6vk3ds9snzfa1579rv865-appstream-1.1.2-dev/include --mandir=/nix/store/mlkzrfsmp3nn5bazb0njaqzkpm2npww7-appstream-1.1.2/share/man --infodir=/nix/store/mlkzrfsmp3nn5bazb0njaqzkpm2npww7-appstream-1.1.2/share/info --localedir=/nix/store/mlkzrfsmp3nn5bazb0njaqzkpm2npww7-appstream-1.1.2/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dapidocs=false -Dc_args=-Wno-error=missing-include-dirs -Ddocs=false -Dvapi=true -Dinstalled_test_prefix=/nix/store/1jlbjczcpdm946m8fadq2rm5ifp796ia-appstream-1.1.2-installedTests -Dcompose=true -Dgir=true -Dsystemd=false
The Meson build system
Version: 1.10.2
Source dir: /nix/var/nix/builds/nix-36578-1862531265/source
Build dir: /nix/var/nix/builds/nix-36578-1862531265/source/build
Build type: native build
Project name: AppStream
Project version: 1.1.2
C compiler for the host machine: clang (clang 21.1.8 "clang version 21.1.8")
C linker for the host machine: clang ld64 954.16
Host machine cpu family: aarch64
Host machine cpu: aarch64
Compiler for C supports arguments -Werror=shadow: YES
Compiler for C supports arguments -Werror=empty-body: YES
Compiler for C supports arguments -Werror=strict-prototypes: YES
Compiler for C supports arguments -Werror=missing-prototypes: YES
Compiler for C supports arguments -Werror=implicit-function-declaration: YES
Compiler for C supports arguments -Werror=pointer-arith: YES
Compiler for C supports arguments -Werror=missing-declarations: YES
Compiler for C supports arguments -Werror=return-type: YES
Compiler for C supports arguments -Werror=int-conversion: YES
Compiler for C supports arguments -Werror=incompatible-pointer-types: YES
Compiler for C supports arguments -Werror=misleading-indentation: YES
Compiler for C supports arguments -Werror=missing-include-dirs: YES
Compiler for C supports arguments -Werror=declaration-after-statement: YES
Compiler for C supports arguments -Werror=format-security: YES
Compiler for C supports arguments -Wno-missing-field-initializers: YES
Compiler for C supports arguments -Wno-error=missing-field-initializers: YES
Compiler for C supports arguments -Wno-unused-parameter: YES
Compiler for C supports arguments -Wno-error=unused-parameter: YES
Found pkg-config: YES (/nix/store/7693fhfqg2hddwl3kbbpinrdqdp71nq2-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency glib-2.0 found: YES 2.86.3
Run-time dependency gobject-2.0 found: YES 2.86.3
Run-time dependency gio-2.0 found: YES 2.86.3
Run-time dependency libcurl found: YES 8.19.0
Run-time dependency libxml-2.0 found: YES 2.15.1
Run-time dependency libfyaml found: YES 0.9.6
Run-time dependency xmlb found: YES 0.3.25
Run-time dependency libzstd found: YES 1.5.7
Run-time dependency gobject-introspection-1.0 found: YES 1.86.0
Library stemmer found: YES
Has header "libstemmer.h" : YES
Program gperf found: YES (/nix/store/a95nrya1hpvawrg4nljbns2a79xl140z-gperf-3.3/bin/gperf)
Configuring config.h using configuration
Configuring as-version.h using configuration
Dependency glib-2.0 found: YES 2.86.3 (cached)
Program /nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/bin/glib-mkenums found: YES (/nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/bin/glib-mkenums)
Dependency glib-2.0 found: YES 2.86.3 (cached)
Program /nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/bin/glib-mkenums found: YES (/nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/bin/glib-mkenums)
Dependency gio-2.0 found: YES 2.86.3 (cached)
Program /nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/bin/glib-compile-resources found: YES (/nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/bin/glib-compile-resources)
Found pkg-config: YES (/nix/store/7693fhfqg2hddwl3kbbpinrdqdp71nq2-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Program sed found: YES (/nix/store/k6894r7p4545j4sbsyq698pqjwa8vfkh-gnused-4.9/bin/sed)
Dependency gobject-introspection-1.0 found: YES 1.86.0 (cached)
Dependency gobject-introspection-1.0 found: YES 1.86.0 (cached)
Program /nix/store/9hvyfjm2lxgypqdnggnk7f8z7f6cg915-gobject-introspection-1.86.0-dev/bin/g-ir-scanner found: YES (/nix/store/9hvyfjm2lxgypqdnggnk7f8z7f6cg915-gobject-introspection-1.86.0-dev/bin/g-ir-scanner)
Dependency gobject-introspection-1.0 found: YES 1.86.0 (cached)
Program /nix/store/9hvyfjm2lxgypqdnggnk7f8z7f6cg915-gobject-introspection-1.86.0-dev/bin/g-ir-compiler found: YES (/nix/store/9hvyfjm2lxgypqdnggnk7f8z7f6cg915-gobject-introspection-1.86.0-dev/bin/g-ir-compiler)
Dependency glib-2.0 found: YES 2.86.3 (cached)
Program /nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/bin/glib-mkenums found: YES (/nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/bin/glib-mkenums)
Dependency glib-2.0 found: YES 2.86.3 (cached)
Program /nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/bin/glib-mkenums found: YES (/nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/bin/glib-mkenums)
Dependency gio-2.0 found: YES 2.86.3 (cached)
Program /nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/bin/glib-compile-resources found: YES (/nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/bin/glib-compile-resources)
Run-time dependency cairo found: YES 1.18.4
Run-time dependency gdk-pixbuf-2.0 found: YES 2.44.5
Run-time dependency freetype2 found: YES 26.5.20
Run-time dependency pango found: YES 1.57.0
Run-time dependency fontconfig found: YES 2.17.1
Library m found: YES
Run-time dependency librsvg-2.0 found: YES 2.61.4
Program sed found: YES (/nix/store/k6894r7p4545j4sbsyq698pqjwa8vfkh-gnused-4.9/bin/sed)
Program msgfmt found: YES (/nix/store/y232hw0pamh3zsmjf8ilfyq2ichnzv6q-gettext-1.0/bin/msgfmt)
Program msginit found: YES (/nix/store/y232hw0pamh3zsmjf8ilfyq2ichnzv6q-gettext-1.0/bin/msginit)
Program msgmerge found: YES (/nix/store/y232hw0pamh3zsmjf8ilfyq2ichnzv6q-gettext-1.0/bin/msgmerge)
Program xgettext found: YES (/nix/store/y232hw0pamh3zsmjf8ilfyq2ichnzv6q-gettext-1.0/bin/xgettext)
Program itstool found: YES (/nix/store/40m05xpabri5m3yx8x9ad7i5jzb2iy0l-itstool-2.0.7/bin/itstool)
Program vapigen found: YES (/nix/store/pha3ch9sniqhci73j7f840hz1x1qi6vj-vala-0.56.18/bin/vapigen)
Run-time dependency bash-completion found: YES 2.17.0
contrib/meson.build:15: WARNING: Project targets '>=0.62' but uses feature introduced in '1.3.0': dependency.get_variable keyword argument "pkgconfig_define" with more than one pair. In previous versions, this silently returned a malformed value.
Program xsltproc found: YES (/nix/store/7qpvi6r28cp44whp28ig2x4y5z6cznz3-libxslt-1.1.45-bin/bin/xsltproc)
Configuring metainfo-validate.test using configuration
Build targets in project: 88
WARNING: Project specifies a minimum meson_version '>=0.62' but uses features which were added in newer versions:
 * 1.3.0: {'dependency.get_variable keyword argument "pkgconfig_define" with more than one pair'}

AppStream 1.1.2

  User defined options
    apidocs              : false
    auto_features        : enabled
    bindir               : /nix/store/mlkzrfsmp3nn5bazb0njaqzkpm2npww7-appstream-1.1.2/bin
    buildtype            : plain
    c_args               : -Wno-error=missing-include-dirs
    compose              : true
    docs                 : false
    gir                  : true
    includedir           : /nix/store/67l92bqbwkv6vk3ds9snzfa1579rv865-appstream-1.1.2-dev/include
    infodir              : /nix/store/mlkzrfsmp3nn5bazb0njaqzkpm2npww7-appstream-1.1.2/share/info
    installed_test_prefix: /nix/store/1jlbjczcpdm946m8fadq2rm5ifp796ia-appstream-1.1.2-installedTests
    libdir               : /nix/store/mlkzrfsmp3nn5bazb0njaqzkpm2npww7-appstream-1.1.2/lib
    libexecdir           : /nix/store/mlkzrfsmp3nn5bazb0njaqzkpm2npww7-appstream-1.1.2/libexec
    localedir            : /nix/store/mlkzrfsmp3nn5bazb0njaqzkpm2npww7-appstream-1.1.2/share/locale
    mandir               : /nix/store/mlkzrfsmp3nn5bazb0njaqzkpm2npww7-appstream-1.1.2/share/man
    prefix               : /nix/store/mlkzrfsmp3nn5bazb0njaqzkpm2npww7-appstream-1.1.2
    sbindir              : /nix/store/mlkzrfsmp3nn5bazb0njaqzkpm2npww7-appstream-1.1.2/sbin
    systemd              : false
    vapi                 : true
    wrap_mode            : nodownload

Found ninja-1.13.2 at /nix/store/32h48hgy7maisr8p4cpr0fn9ikrzi31x-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j10
[1/193] Generating src/as-resources_c with a custom command
[2/193] Generating src/as-resources_h with a custom command
[3/193] Generating src/gperf as-xml-tag with a custom command
[4/193] Generating src/gperf as-yaml-tag with a custom command
[5/193] Generating compose/asc-resources_c with a custom command
[6/193] Generating compose/asc-resources_h with a custom command
[7/193] Building translation po/ain/LC_MESSAGES/appstream-ain.mo
[8/193] Building translation po/ar/LC_MESSAGES/appstream-ar.mo
[9/193] Building translation po/bg/LC_MESSAGES/appstream-bg.mo
[10/193] Building translation po/bn/LC_MESSAGES/appstream-bn.mo
[11/193] Generating GObject enum file src/as-enum-types.c (wrapped by meson because command contains newlines, to capture output)
[12/193] Generating GObject enum file src/as-enum-types.h (wrapped by meson because command contains newlines, to capture output)
[13/193] Generating GObject enum file compose/asc-enums-types.c (wrapped by meson because command contains newlines, to capture output)
[14/193] Building translation po/bn_BD/LC_MESSAGES/appstream-bn_BD.mo
[15/193] Building translation po/ca/LC_MESSAGES/appstream-ca.mo
[16/193] Generating GObject enum file compose/asc-enums-types.h (wrapped by meson because command contains newlines, to capture output)
[17/193] Building translation po/ckb/LC_MESSAGES/appstream-ckb.mo
[18/193] Building translation po/cs/LC_MESSAGES/appstream-cs.mo
[19/193] Building translation po/da/LC_MESSAGES/appstream-da.mo
[20/193] Building translation po/de/LC_MESSAGES/appstream-de.mo
[21/193] Building translation po/en_GB/LC_MESSAGES/appstream-en_GB.mo
[22/193] Compiling C object src/libappstream.5.dylib.p/meson-generated_.._as-resources.c.o
[23/193] Compiling C object src/libappstream.5.dylib.p/meson-generated_.._as-enum-types.c.o
[24/193] Compiling C object src/libappstream.5.dylib.p/as-profile.c.o
[25/193] Compiling C object src/libappstream.5.dylib.p/as-file-monitor.c.o
[26/193] Compiling C object src/libappstream.5.dylib.p/as-desktop-entry.c.o
[27/193] Compiling C object src/libappstream.5.dylib.p/as-curl.c.o
[28/193] Compiling C object src/libappstream.5.dylib.p/as-stemmer.c.o
[29/193] Compiling C object src/libappstream.5.dylib.p/as-cache.c.o
[30/193] Compiling C object src/libappstream.5.dylib.p/as-tag.c.o
[31/193] Compiling C object src/libappstream.5.dylib.p/as-distro-extras.c.o
[32/193] Compiling C object src/libappstream.5.dylib.p/as-utils.c.o
[33/193] Compiling C object src/libappstream.5.dylib.p/as-news-convert.c.o
[34/193] Compiling C object src/libappstream.5.dylib.p/as-zstd-decompressor.c.o
[35/193] Compiling C object src/libappstream.5.dylib.p/as-xml.c.o
[36/193] Compiling C object src/libappstream.5.dylib.p/as-yaml.c.o
[37/193] Compiling C object src/libappstream.5.dylib.p/as-agreement-section.c.o
[38/193] Compiling C object src/libappstream.5.dylib.p/as-agreement.c.o
[39/193] Compiling C object src/libappstream.5.dylib.p/as-branding.c.o
[40/193] Compiling C object src/libappstream.5.dylib.p/as-bundle.c.o
[41/193] Compiling C object src/libappstream.5.dylib.p/as-category.c.o
[42/193] Compiling C object src/libappstream.5.dylib.p/as-artifact.c.o
[43/193] Compiling C object src/libappstream.5.dylib.p/as-checksum.c.o
[44/193] Compiling C object src/libappstream.5.dylib.p/as-context.c.o
[45/193] Compiling C object src/libappstream.5.dylib.p/as-component-box.c.o
[46/193] Compiling C object src/libappstream.5.dylib.p/as-icon.c.o
[47/193] Compiling C object src/libappstream.5.dylib.p/as-developer.c.o
[48/193] Compiling C object src/libappstream.5.dylib.p/as-image.c.o
[49/193] Compiling C object src/libappstream.5.dylib.p/as-issue.c.o
[50/193] Compiling C object src/libappstream.5.dylib.p/as-content-rating.c.o
[51/193] Compiling C object src/libappstream.5.dylib.p/as-launchable.c.o
[52/193] Compiling C object src/libappstream.5.dylib.p/as-provided.c.o
[53/193] Compiling C object src/libappstream.5.dylib.p/as-metadata.c.o
[54/193] Compiling C object src/libappstream.5.dylib.p/as-component.c.o
[55/193] Compiling C object src/libappstream.5.dylib.p/as-reference.c.o
[56/193] Compiling C object src/libappstream.5.dylib.p/as-relation-check-result.c.o
[57/193] Compiling C object src/libappstream.5.dylib.p/as-release-list.c.o
[58/193] Compiling C object src/libappstream.5.dylib.p/as-review.c.o
[59/193] Compiling C object src/libappstream.5.dylib.p/as-pool.c.o
[60/193] Compiling C object src/libappstream.5.dylib.p/as-relation.c.o
[61/193] Compiling C object src/libappstream.5.dylib.p/as-release.c.o
[62/193] Compiling C object src/libappstream.5.dylib.p/as-screenshot.c.o
[63/193] Compiling C object src/libappstream.5.dylib.p/as-validator-issue.c.o
[64/193] Compiling C object src/libappstream.5.dylib.p/as-vercmp.c.o
[65/193] Compiling C object src/libappstream.5.dylib.p/as-version.c.o
[66/193] Compiling C object src/libappstream.5.dylib.p/as-suggested.c.o
[67/193] Compiling C object src/libappstream.5.dylib.p/as-system-info.c.o
[68/193] Compiling C object src/libappstream.5.dylib.p/as-spdx.c.o
[69/193] Compiling C object src/libappstream.5.dylib.p/as-translation.c.o
[70/193] Compiling C object compose/libappstream-compose.0.dylib.p/meson-generated_.._asc-resources.c.o
[71/193] Compiling C object src/libappstream.5.dylib.p/as-video.c.o
[72/193] Compiling C object compose/libappstream-compose.0.dylib.p/meson-generated_.._asc-enums-types.c.o
[73/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-hint-tags.c.o
[74/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-directory-unit.c.o
[75/193] Compiling C object compose/libappstream-compose.0.dylib.p/meson-generated_.._.._src_as-enum-types.c.o
[76/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-hint.c.o
[77/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-font.c.o
[78/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-globals.c.o
[79/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-canvas.c.o
[80/193] Compiling C object src/libappstream.5.dylib.p/as-validator.c.o
[81/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-icon-policy.c.o
[82/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-compose.c.o
[83/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-unit.c.o
[84/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-utils-metainfo.c.o
[85/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-result.c.o
[86/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-utils-l10n.c.o
[87/193] Linking target src/libappstream.5.dylib
FAILED: [code=1] src/libappstream.5.dylib
clang  -o src/libappstream.5.dylib src/libappstream.5.dylib.p/meson-generated_.._as-resources.c.o src/libappstream.5.dylib.p/meson-generated_.._as-enum-types.c.o src/libappstream.5.dylib.p/as-utils.c.o src/libappstream.5.dylib.p/as-cache.c.o src/libappstream.5.dylib.p/as-curl.c.o src/libappstream.5.dylib.p/as-desktop-entry.c.o src/libappstream.5.dylib.p/as-distro-extras.c.o src/libappstream.5.dylib.p/as-file-monitor.c.o src/libappstream.5.dylib.p/as-news-convert.c.o src/libappstream.5.dylib.p/as-profile.c.o src/libappstream.5.dylib.p/as-stemmer.c.o src/libappstream.5.dylib.p/as-tag.c.o src/libappstream.5.dylib.p/as-xml.c.o src/libappstream.5.dylib.p/as-yaml.c.o src/libappstream.5.dylib.p/as-zstd-decompressor.c.o src/libappstream.5.dylib.p/as-agreement.c.o src/libappstream.5.dylib.p/as-agreement-section.c.o src/libappstream.5.dylib.p/as-artifact.c.o src/libappstream.5.dylib.p/as-branding.c.o src/libappstream.5.dylib.p/as-bundle.c.o src/libappstream.5.dylib.p/as-category.c.o src/libappstream.5.dylib.p/as-checksum.c.o src/libappstream.5.dylib.p/as-component.c.o src/libappstream.5.dylib.p/as-component-box.c.o src/libappstream.5.dylib.p/as-content-rating.c.o src/libappstream.5.dylib.p/as-context.c.o src/libappstream.5.dylib.p/as-developer.c.o src/libappstream.5.dylib.p/as-icon.c.o src/libappstream.5.dylib.p/as-image.c.o src/libappstream.5.dylib.p/as-issue.c.o src/libappstream.5.dylib.p/as-launchable.c.o src/libappstream.5.dylib.p/as-metadata.c.o src/libappstream.5.dylib.p/as-pool.c.o src/libappstream.5.dylib.p/as-provided.c.o src/libappstream.5.dylib.p/as-reference.c.o src/libappstream.5.dylib.p/as-relation.c.o src/libappstream.5.dylib.p/as-relation-check-result.c.o src/libappstream.5.dylib.p/as-release.c.o src/libappstream.5.dylib.p/as-release-list.c.o src/libappstream.5.dylib.p/as-review.c.o src/libappstream.5.dylib.p/as-screenshot.c.o src/libappstream.5.dylib.p/as-spdx.c.o src/libappstream.5.dylib.p/as-suggested.c.o src/libappstream.5.dylib.p/as-system-info.c.o src/libappstream.5.dylib.p/as-translation.c.o src/libappstream.5.dylib.p/as-validator.c.o src/libappstream.5.dylib.p/as-validator-issue.c.o src/libappstream.5.dylib.p/as-vercmp.c.o src/libappstream.5.dylib.p/as-version.c.o src/libappstream.5.dylib.p/as-video.c.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -shared -install_name @rpath/libappstream.5.dylib -compatibility_version 5 -current_version 5 /nix/store/02ir08slrmc29zk4jjhzw6ljiyj9f54x-glib-2.86.3/lib/libglib-2.0.dylib /nix/store/02ir08slrmc29zk4jjhzw6ljiyj9f54x-glib-2.86.3/lib/libgobject-2.0.dylib /nix/store/12mp5fb651ivly10ka3xiz0098fzfp4c-curl-8.19.0/lib/libcurl.dylib /nix/store/ysakxr6kpryrdr77sriim9rdc8593jiy-libxmlb-0.3.25-lib/lib/libxmlb.dylib /nix/store/02ir08slrmc29zk4jjhzw6ljiyj9f54x-glib-2.86.3/lib/libgio-2.0.dylib /nix/store/1ij1f33zqwsbhrkpag7d0yz04p64m2fl-libxml2-2.15.1/lib/libxml2.dylib -lpthread none required /nix/store/6ni0zcjfzigrn0mzaz5ia830293s99xy-libfyaml-0.9.6/lib/libfyaml.dylib /nix/store/ff0aj2pp85sl42xvb2w59ynbk1330ygp-zstd-1.5.7/lib/libzstd.dylib -lstemmer
clang: error: no such file or directory: 'none'
clang: error: no such file or directory: 'required'
[88/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-image.c.o
[89/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-utils-screenshots.c.o
[90/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-utils-fonts.c.o
[91/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-utils.c.o
[92/193] Compiling C object tools/appstreamcli.p/meson-generated_.._.._src_as-enum-types.c.o
[93/193] Compiling C object tools/appstreamcli.p/ascli-actions-pkgmgr.c.o
[94/193] Compiling C object tools/appstreamcli.p/ascli-utils.c.o
[95/193] Compiling C object tools/appstreamcli.p/ascli-actions-validate.c.o
[96/193] Compiling C object tools/appstreamcli.p/appstreamcli.c.o
ninja: build stopped: subcommand failed.
```

### Additional context

I was attempting to run `baobab` which transitively depends on this library.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.13.1) 2.32.4`
 - nixpkgs: `/nix/store/jzd9vz08h5b7s3rgxzpw28mpw4rxk2ra-source`

### Notify maintainers

There are no maintainers on the appstream package, but since this is a required dependency of libadwaita I'll include their pings here.

@dotlambda @bobby285271 @dasj19 @hedning @jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/514566
