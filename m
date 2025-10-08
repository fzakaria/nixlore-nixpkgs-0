From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] or-tools: enable SCIP support
Date: Wed, 08 Oct 2025 13:58:06 +0000
Message-ID: <435899.c3381679109@nixpkgs.nixlore.dev>
In-Reply-To: <435899@nixpkgs.nixlore.dev>
References: <435899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435899#issuecomment-3381679109
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435899`
Commit: `bf7ac2bbefb38c65e61be634952f986f08cd8503`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- scipopt-gcg

  :white_check_mark: 6 packages built:

- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)
- scipopt-scip
- scipopt-ug

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- openroad
- scipopt-gcg

  :white_check_mark: 5 packages built:

- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)
- scipopt-scip
- scipopt-ug

---
### `x86_64-darwin`

  :x: 6 packages failed to build:

- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)
- scipopt-scip
- scipopt-ug

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)
- scipopt-scip
- scipopt-ug

---

Error logs: `x86_64-linux`

scipopt-gcg
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
mkdir: created directory &#x27;/nix/store/7hyyr75sjg4r2bl2srxiq1556k1n753r-scipopt-gcg-372&#x27;
mkdir: created directory &#x27;/nix/store/7hyyr75sjg4r2bl2srxiq1556k1n753r-scipopt-gcg-372/scip&#x27;
&#x27;/nix/store/7hyyr75sjg4r2bl2srxiq1556k1n753r-scipopt-gcg-372/scip/src&#x27; -&gt; &#x27;/nix/store/mwzlqfizx01xh15074pskrw2f142gi5h-source/src/&#x27;
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/7hyyr75sjg4r2bl2srxiq1556k1n753r-scipopt-gcg-372/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/7hyyr75sjg4r2bl2srxiq1556k1n753r-scipopt-gcg-372/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/7hyyr75sjg4r2bl2srxiq1556k1n753r-scipopt-gcg-372/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/7hyyr75sjg4r2bl2srxiq1556k1n753r-scipopt-gcg-372/share/doc/GCG -DCMAKE_INSTALL_INFODIR=/nix/store/7hyyr75sjg4r2bl2srxiq1556k1n753r-scipopt-gcg-372/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/7hyyr75sjg4r2bl2srxiq1556k1n753r-scipopt-gcg-372/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/7hyyr75sjg4r2bl2srxiq1556k1n753r-scipopt-gcg-372/include -DCMAKE_INSTALL_SBINDIR=/nix/store/7hyyr75sjg4r2bl2srxiq1556k1n753r-scipopt-gcg-372/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/7hyyr75sjg4r2bl2srxiq1556k1n753r-scipopt-gcg-372/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/7hyyr75sjg4r2bl2srxiq1556k1n753r-scipopt-gcg-372/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/7hyyr75sjg4r2bl2srxiq1556k1n753r-scipopt-gcg-372 -DSCIPOptSuite_SOURCE_DIR=/nix/store/7hyyr75sjg4r2bl2srxiq1556k1n753r-scipopt-gcg-372
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---

Error logs: `aarch64-linux`

openroad
<pre>IntegrationTest tcl stt log_compare            =   4.53 sec*proc (7 tests)
IntegrationTest tcl tap log_compare            =   9.51 sec*proc (25 tests)
IntegrationTest tcl upf log_compare            =   3.71 sec*proc (3 tests)
IntegrationTest tcl utl log_compare            =   1.73 sec*proc (6 tests)
IntegrationTest tcl utl passfail               =   0.32 sec*proc (1 test)

Total Test time (real) = 3068.88 sec

The following tests FAILED:
        542 - dpo.multi_height1.tcl (Failed)                    IntegrationTest tcl dpo log_compare
        730 - cts.balance_levels.tcl (Failed)                   IntegrationTest tcl cts log_compare
        731 - cts.balance_levels.py (Failed)                    IntegrationTest python cts log_compare
        747 - cts.lvt_lib.tcl (Failed)                          IntegrationTest tcl cts log_compare
        921 - psm.gcd_all_vss.tcl (Failed)                      IntegrationTest tcl psm log_compare
        922 - psm.gcd_em_test_vdd.tcl (Failed)                  IntegrationTest tcl psm log_compare
        923 - psm.gcd_em_test_vdd.py (Failed)                   IntegrationTest python psm log_compare
        936 - psm.insert_decap1.tcl (Failed)                    IntegrationTest tcl psm log_compare
        938 - psm.insert_decap_with_padding1.tcl (Failed)       IntegrationTest tcl psm log_compare
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

scipopt-gcg
<pre>unpacking source archive /nix/store/ann44689gy381snjm5rbcwmv8xmqkwjl-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mkdir: created directory &#x27;/nix/store/5kgvycydy5biqkp5jydjh9b0wgr7lp31-scipopt-gcg-372&#x27;
mkdir: created directory &#x27;/nix/store/5kgvycydy5biqkp5jydjh9b0wgr7lp31-scipopt-gcg-372/scip&#x27;
&#x27;/nix/store/5kgvycydy5biqkp5jydjh9b0wgr7lp31-scipopt-gcg-372/scip/src&#x27; -&gt; &#x27;/nix/store/mwzlqfizx01xh15074pskrw2f142gi5h-source/src/&#x27;
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/5kgvycydy5biqkp5jydjh9b0wgr7lp31-scipopt-gcg-372/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/5kgvycydy5biqkp5jydjh9b0wgr7lp31-scipopt-gcg-372/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/5kgvycydy5biqkp5jydjh9b0wgr7lp31-scipopt-gcg-372/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/5kgvycydy5biqkp5jydjh9b0wgr7lp31-scipopt-gcg-372/share/doc/GCG -DCMAKE_INSTALL_INFODIR=/nix/store/5kgvycydy5biqkp5jydjh9b0wgr7lp31-scipopt-gcg-372/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/5kgvycydy5biqkp5jydjh9b0wgr7lp31-scipopt-gcg-372/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/5kgvycydy5biqkp5jydjh9b0wgr7lp31-scipopt-gcg-372/include -DCMAKE_INSTALL_SBINDIR=/nix/store/5kgvycydy5biqkp5jydjh9b0wgr7lp31-scipopt-gcg-372/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/5kgvycydy5biqkp5jydjh9b0wgr7lp31-scipopt-gcg-372/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/5kgvycydy5biqkp5jydjh9b0wgr7lp31-scipopt-gcg-372/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/5kgvycydy5biqkp5jydjh9b0wgr7lp31-scipopt-gcg-372 -DSCIPOptSuite_SOURCE_DIR=/nix/store/5kgvycydy5biqkp5jydjh9b0wgr7lp31-scipopt-gcg-372
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
