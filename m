From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] civetweb: 1.15 -> 1.16, apply patch for CVE-2025-55763
Date: Mon, 06 Oct 2025 06:54:48 +0000
Message-ID: <446986.c3370165930@nixpkgs.nixlore.dev>
In-Reply-To: <446986@nixpkgs.nixlore.dev>
References: <446986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446986#issuecomment-3370165930
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446986`
Commit: `f9284ceeeb49836e1d5f1198cd89018283f724c0`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- orthanc-plugin-dicomweb
- proxysql

  :white_check_mark: 18 packages built:

- civetweb
- civetweb.dev
- hydra
- hydra.doc
- luanti
- luanti-server
- orthanc
- orthanc-framework
- orthanc.dev
- orthanc.doc
- prometheus-cpp
- prometheus-cpp.dev
- python312Packages.zeek (python312Packages.zeek.py)
- python313Packages.zeek (python313Packages.zeek.py)
- saunafs
- saunafs.dev
- saunafs.man
- zeek

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- orthanc-plugin-dicomweb
- proxysql

  :white_check_mark: 18 packages built:

- civetweb
- civetweb.dev
- hydra
- hydra.doc
- luanti
- luanti-server
- orthanc
- orthanc-framework
- orthanc.dev
- orthanc.doc
- prometheus-cpp
- prometheus-cpp.dev
- python312Packages.zeek (python312Packages.zeek.py)
- python313Packages.zeek (python313Packages.zeek.py)
- saunafs
- saunafs.dev
- saunafs.man
- zeek

---

Error logs: `x86_64-linux`

orthanc-plugin-dicomweb
<pre>unpacking source archive /nix/store/g1lx38a3jzagpb0gmdhafr3p115mnmdg-hg-archive
source root is hg-archive
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/zkgqmy49jjigc3hmibw6z827snsc15va-orthanc-plugin-dicomweb-1.20/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/zkgqmy49jjigc3hmibw6z827snsc15va-orthanc-plugin-dicomweb-1.20/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/zkgqmy49jjigc3hmibw6z827snsc15va-orthanc-plugin-dicomweb-1.20/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/zkgqmy49jjigc3hmibw6z827snsc15va-orthanc-plugin-dicomweb-1.20/share/doc/OrthancDicomWeb -DCMAKE_INSTALL_INFODIR=/nix/store/zkgqmy49jjigc3hmibw6z827snsc15va-orthanc-plugin-dicomweb-1.20/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/zkgqmy49jjigc3hmibw6z827snsc15va-orthanc-plugin-dicomweb-1.20/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/zkgqmy49jjigc3hmibw6z827snsc15va-orthanc-plugin-dicomweb-1.20/include -DCMAKE_INSTALL_SBINDIR=/nix/store/zkgqmy49jjigc3hmibw6z827snsc15va-orthanc-plugin-dicomweb-1.20/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/zkgqmy49jjigc3hmibw6z827snsc15va-orthanc-plugin-dicomweb-1.20/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/zkgqmy49jjigc3hmibw6z827snsc15va-orthanc-plugin-dicomweb-1.20/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/zkgqmy49jjigc3hmibw6z827snsc15va-orthanc-plugin-dicomweb-1.20 -DCMAKE_BUILD_TYPE=Release -DSTATIC_BUILD=OFF -DORTHANC_FRAMEWORK_SOURCE=system -DORTHANC_FRAMEWORK_ROOT=/nix/store/wvvgz485dk8xsrnyqy484ll8nwn8cg2q-orthanc-framework-1.12.9/include/orthanc-framework
CMake Error at CMakeLists.txt:22 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

proxysql
<pre>  CC       ../lib/curlx/libcurltool_la-timediff.lo
  CC       ../lib/curlx/libcurltool_la-timeval.lo
  CC       ../lib/curlx/libcurltool_la-version_win32.lo
  CC       ../lib/curlx/libcurltool_la-wait.lo
  CC       ../lib/curlx/libcurltool_la-warnless.lo
  CC       curl-tool_ca_embed.o
  CCLD     curlinfo
  CCLD     curl
  CCLD     libcurltool.la
make[3]: Leaving directory &#x27;/build/source/deps/curl/curl-8.16.0/src&#x27;
Making all in scripts
make[3]: Entering directory &#x27;/build/source/deps/curl/curl-8.16.0/scripts&#x27;
make[3]: Nothing to be done for &#x27;all&#x27;.
make[3]: Leaving directory &#x27;/build/source/deps/curl/curl-8.16.0/scripts&#x27;
make[3]: Entering directory &#x27;/build/source/deps/curl/curl-8.16.0&#x27;
make[3]: Nothing to be done for &#x27;all-am&#x27;.
make[3]: Leaving directory &#x27;/build/source/deps/curl/curl-8.16.0&#x27;
make[2]: Leaving directory &#x27;/build/source/deps/curl/curl-8.16.0&#x27;
make[1]: Leaving directory &#x27;/build/source/deps&#x27;
make: *** [Makefile:269: build_deps_default] Error 2</pre>

---

Error logs: `aarch64-linux`

orthanc-plugin-dicomweb
<pre>Running phase: unpackPhase
unpacking source archive /nix/store/g1lx38a3jzagpb0gmdhafr3p115mnmdg-hg-archive
source root is hg-archive
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/p0wkwi233isc7m57827mkhr68kr4pmlh-orthanc-plugin-dicomweb-1.20/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/p0wkwi233isc7m57827mkhr68kr4pmlh-orthanc-plugin-dicomweb-1.20/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/p0wkwi233isc7m57827mkhr68kr4pmlh-orthanc-plugin-dicomweb-1.20/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/p0wkwi233isc7m57827mkhr68kr4pmlh-orthanc-plugin-dicomweb-1.20/share/doc/OrthancDicomWeb -DCMAKE_INSTALL_INFODIR=/nix/store/p0wkwi233isc7m57827mkhr68kr4pmlh-orthanc-plugin-dicomweb-1.20/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/p0wkwi233isc7m57827mkhr68kr4pmlh-orthanc-plugin-dicomweb-1.20/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/p0wkwi233isc7m57827mkhr68kr4pmlh-orthanc-plugin-dicomweb-1.20/include -DCMAKE_INSTALL_SBINDIR=/nix/store/p0wkwi233isc7m57827mkhr68kr4pmlh-orthanc-plugin-dicomweb-1.20/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/p0wkwi233isc7m57827mkhr68kr4pmlh-orthanc-plugin-dicomweb-1.20/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/p0wkwi233isc7m57827mkhr68kr4pmlh-orthanc-plugin-dicomweb-1.20/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/p0wkwi233isc7m57827mkhr68kr4pmlh-orthanc-plugin-dicomweb-1.20 -DCMAKE_BUILD_TYPE=Release -DSTATIC_BUILD=OFF -DORTHANC_FRAMEWORK_SOURCE=system -DORTHANC_FRAMEWORK_ROOT=/nix/store/9hdi1n636lqxpga2sphnqgb7lqnm2abs-orthanc-framework-1.12.9/include/orthanc-framework
CMake Error at CMakeLists.txt:22 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

proxysql
<pre>  CC       ../lib/curlx/libcurltool_la-timediff.lo
  CC       ../lib/curlx/libcurltool_la-timeval.lo
  CC       ../lib/curlx/libcurltool_la-version_win32.lo
  CC       ../lib/curlx/libcurltool_la-wait.lo
  CC       ../lib/curlx/libcurltool_la-warnless.lo
  CC       curl-tool_ca_embed.o
  CCLD     curlinfo
  CCLD     curl
  CCLD     libcurltool.la
make[3]: Leaving directory &#x27;/build/source/deps/curl/curl-8.16.0/src&#x27;
Making all in scripts
make[3]: Entering directory &#x27;/build/source/deps/curl/curl-8.16.0/scripts&#x27;
make[3]: Nothing to be done for &#x27;all&#x27;.
make[3]: Leaving directory &#x27;/build/source/deps/curl/curl-8.16.0/scripts&#x27;
make[3]: Entering directory &#x27;/build/source/deps/curl/curl-8.16.0&#x27;
make[3]: Nothing to be done for &#x27;all-am&#x27;.
make[3]: Leaving directory &#x27;/build/source/deps/curl/curl-8.16.0&#x27;
make[2]: Leaving directory &#x27;/build/source/deps/curl/curl-8.16.0&#x27;
make[1]: Leaving directory &#x27;/build/source/deps&#x27;
make: *** [Makefile:269: build_deps_default] Error 2</pre>
