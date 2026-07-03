From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove redundant SETUPTOOLS_SCM_PRETEND_VERSION setters
Date: Fri, 03 Jul 2026 01:03:35 +0000
Message-ID: <537971.c4871694300@nixpkgs.nixlore.dev>
In-Reply-To: <537971@nixpkgs.nixlore.dev>
References: <537971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537971#issuecomment-4871694300
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537971`
Commit: `a2062b746456955928041671222531f6b069d582`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.linearmodels
- python313Packages.linearmodels.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python314Packages.linearmodels
- python314Packages.linearmodels.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist

  :white_check_mark: 1 test built:

- nixosTests.simple-vm

  :white_check_mark: 388 packages built:

- OVMFFull
- OVMFFull.fd
- alpine-make-vm-image
- android-image-kitchen
- argononed
- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- binwalk
- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
- colima
- copyparty
- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- copyparty.dist
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- culvert
- debos
- depthcharge-tools
- depthcharge-tools.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- dt-schema (python313Packages.dtschema)
- dt-schema.dist (python313Packages.dtschema.dist)
- dtc
- dumpyara
- dumpyara.dist
- fwts
- ghidra-extensions.ghidraninja-ghidra-scripts
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- gnome-boxes
- goldboot
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- kata-runtime
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- lima
- lima-full
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- mkosi-full
- mkosi-full.dist
- mkosi-full.man
- nemu
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- open-watcom-bin
- open-watcom-bin-unwrapped
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- out-of-tree
- prowler
- prowler.dist
- python313Packages.amd-aiter
- python313Packages.amd-aiter.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.control
- python313Packages.control.dist
- python313Packages.cvxopt
- python313Packages.cvxopt.dist
- python313Packages.cvxpy
- python313Packages.cvxpy.dist
- python313Packages.flash-attn-4
- python313Packages.flash-attn-4.dist
- python313Packages.geoarrow-c
- python313Packages.geoarrow-c.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geoarrow-types
- python313Packages.geoarrow-types.dist
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.libfdt
- python313Packages.mim-solvers
- python313Packages.nipreps-versions
- python313Packages.nipreps-versions.dist
- python313Packages.openstacksdk
- python313Packages.openstacksdk.dist
- python313Packages.openstacksdk.man
- python313Packages.os-client-config
- python313Packages.os-client-config.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.oslo-concurrency
- python313Packages.oslo-concurrency.dist
- python313Packages.oslo-db
- python313Packages.oslo-db.dist
- python313Packages.oslo-log
- python313Packages.oslo-log.dist
- python313Packages.oslo-metrics
- python313Packages.oslo-metrics.dist
- python313Packages.oslo-serialization
- python313Packages.oslo-serialization.dist
- python313Packages.oslo-utils
- python313Packages.oslo-utils.dist
- python313Packages.osprofiler
- python313Packages.osprofiler.dist
- python313Packages.osqp
- python313Packages.osqp.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pepit
- python313Packages.pepit.dist
- python313Packages.picos
- python313Packages.picos.dist
- python313Packages.pillow-jpls
- python313Packages.pillow-jpls.dist
- python313Packages.pyfatfs
- python313Packages.pyfatfs.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-cinderclient
- python313Packages.python-cinderclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-keystoneclient
- python313Packages.python-keystoneclient.dist
- python313Packages.python-novaclient
- python313Packages.python-novaclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- python313Packages.python-otcextensions
- python313Packages.python-otcextensions.dist
- swiftclient (python313Packages.python-swiftclient)
- swiftclient.dist (python313Packages.python-swiftclient.dist)
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)
- python313Packages.qpsolvers
- python313Packages.qpsolvers.dist
- python313Packages.qutip
- python313Packages.qutip.dist
- python313Packages.riscv-model
- python313Packages.riscv-model.dist
- python313Packages.scikit-survival
- python313Packages.scikit-survival.dist
- python313Packages.sebaubuntu-libs
- python313Packages.sebaubuntu-libs.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.trsfile
- python313Packages.trsfile.dist
- python314Packages.amd-aiter
- python314Packages.amd-aiter.dist
- python314Packages.control
- python314Packages.control.dist
- python314Packages.cot
- python314Packages.cot.dist
- python314Packages.cvxopt
- python314Packages.cvxopt.dist
- python314Packages.cvxpy
- python314Packages.cvxpy.dist
- python314Packages.dtschema
- python314Packages.dtschema.dist
- python314Packages.flash-attn-4
- python314Packages.flash-attn-4.dist
- python314Packages.geoarrow-c
- python314Packages.geoarrow-c.dist
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-pyarrow.dist
- python314Packages.geoarrow-types
- python314Packages.geoarrow-types.dist
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- python314Packages.jaxopt
- python314Packages.jaxopt.dist
- python314Packages.keystoneauth1
- python314Packages.keystoneauth1.dist
- python314Packages.libfdt
- python314Packages.mim-solvers
- python314Packages.nipreps-versions
- python314Packages.nipreps-versions.dist
- python314Packages.openstacksdk
- python314Packages.openstacksdk.dist
- python314Packages.openstacksdk.man
- python314Packages.os-client-config
- python314Packages.os-client-config.dist
- python314Packages.osc-lib
- python314Packages.osc-lib.dist
- python314Packages.osc-placement
- python314Packages.osc-placement.dist
- python314Packages.oslo-concurrency
- python314Packages.oslo-concurrency.dist
- python314Packages.oslo-db
- python314Packages.oslo-db.dist
- python314Packages.oslo-log
- python314Packages.oslo-log.dist
- python314Packages.oslo-metrics
- python314Packages.oslo-metrics.dist
- python314Packages.oslo-serialization
- python314Packages.oslo-serialization.dist
- python314Packages.oslo-utils
- python314Packages.oslo-utils.dist
- python314Packages.osprofiler
- python314Packages.osprofiler.dist
- python314Packages.osqp
- python314Packages.osqp.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.pepit
- python314Packages.pepit.dist
- python314Packages.picos
- python314Packages.picos.dist
- python314Packages.pillow-jpls
- python314Packages.pillow-jpls.dist
- python314Packages.python-aodhclient
- python314Packages.python-aodhclient.dist
- python314Packages.python-barbicanclient
- python314Packages.python-barbicanclient.dist
- python314Packages.python-cinderclient
- python314Packages.python-cinderclient.dist
- python314Packages.python-designateclient
- python314Packages.python-designateclient.dist
- python314Packages.python-glanceclient
- python314Packages.python-glanceclient.dist
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-ironicclient
- python314Packages.python-ironicclient.dist
- python314Packages.python-keystoneclient
- python314Packages.python-keystoneclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-manilaclient
- python314Packages.python-manilaclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-novaclient
- python314Packages.python-novaclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist
- python314Packages.python-otcextensions
- python314Packages.python-otcextensions.dist
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.python-watcherclient
- python314Packages.python-watcherclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
- python314Packages.qpsolvers
- python314Packages.qpsolvers.dist
- python314Packages.qutip
- python314Packages.qutip.dist
- python314Packages.riscv-model
- python314Packages.riscv-model.dist
- python314Packages.scikit-survival
- python314Packages.scikit-survival.dist
- python314Packages.sebaubuntu-libs
- python314Packages.sebaubuntu-libs.dist
- python314Packages.tempest
- python314Packages.tempest.dist
- python314Packages.templateflow
- python314Packages.templateflow.dist
- python314Packages.trsfile
- python314Packages.trsfile.dist
- qemu
- qemu-utils
- qemu-utils.debug
- qemu-utils.doc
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
- qemu_test
- qemu_test.debug
- qemu_test.doc
- qemu_test.ga
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- qtemu
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- restool
- sage
- sageWithDoc
- savepagenow
- savepagenow.dist
- seconlay
- skypilot
- skypilot.dist
- snagboot
- snagboot.dist
- solo5
- solo5.debug
- spike
- sunxi-tools
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.references
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- ubootPythonTools.binman
- ubootPythonTools.binman.dist
- ubootPythonTools.dtoc
- ubootPythonTools.dtoc.dist
- ubootQemuX86
- ubootQemuX86_64
- ubootTools
- ubootTools.man
- unblob
- unblob.dist
- vagrant
- virt-v2v
- vmctl
- youtrack
- zpool-auto-expand-partitions

---

Error logs: `x86_64-linux`

python313Packages.linearmodels
<pre>Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 7.0
Including all tracked files automatically
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 7.0
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel -Cbuild-dir=build
* Getting build dependencies for wheel...
* Building wheel...
+ meson setup /build/source /build/source/build -Dbuildtype=release -Db_ndebug=if-release -Db_vscrt=md --vsenv --native-file=/build/source/build/meson-python-native-file.ini
The Meson build system
Version: 1.10.2
Source dir: /build/source
Build dir: /build/source/build
Build type: native build

../meson.build:7:12: ERROR: Command `/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3.13 /build/source/linearmodels/_build/git_version.py` failed with status 1.

A full log can be found at /build/source/build/meson-logs/meson-log.txt

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.niworkflows
<pre>  File &quot;/nix/store/ysmskyzs4kqnq450vaq0j004mjbznw73-python3.13-hatchling-1.29.0/lib/python3.13/site-packages/hatchling/metadata/core.py&quot;, line 265, in validate_fields
    _ = self.version
        ^^^^^^^^^^^^
  File &quot;/nix/store/ysmskyzs4kqnq450vaq0j004mjbznw73-python3.13-hatchling-1.29.0/lib/python3.13/site-packages/hatchling/metadata/core.py&quot;, line 149, in version
    self._version = self._get_version()
                    ~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/ysmskyzs4kqnq450vaq0j004mjbznw73-python3.13-hatchling-1.29.0/lib/python3.13/site-packages/hatchling/metadata/core.py&quot;, line 248, in _get_version
    version = self.hatch.version.cached
              ^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ysmskyzs4kqnq450vaq0j004mjbznw73-python3.13-hatchling-1.29.0/lib/python3.13/site-packages/hatchling/metadata/core.py&quot;, line 1456, in cached
    raise type(e)(message) from None
LookupError: Error getting the version from source `vcs`: setuptools-scm was unable to detect version for /build/source.

Make sure you&#x27;re either building from a fully intact git repository or PyPI tarballs. Most other sources (such as GitHub&#x27;s tarballs, a git checkout without the .git folder) don&#x27;t contain the necessary metadata and will not work.

For example, if you&#x27;re using pip, instead of https://github.com/user/proj/archive/master.zip use git+https://github.com/user/proj.git#egg=proj

Alternatively, set the version with the environment variable SETUPTOOLS_SCM_PRETEND_VERSION_FOR_${NORMALIZED_DIST_NAME} as described in https://setuptools-scm.readthedocs.io/en/latest/config/

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.linearmodels
<pre>Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 7.0
Including all tracked files automatically
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 7.0
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel -Cbuild-dir=build
* Getting build dependencies for wheel...
* Building wheel...
+ meson setup /build/source /build/source/build -Dbuildtype=release -Db_ndebug=if-release -Db_vscrt=md --vsenv --native-file=/build/source/build/meson-python-native-file.ini
The Meson build system
Version: 1.10.2
Source dir: /build/source
Build dir: /build/source/build
Build type: native build

../meson.build:7:12: ERROR: Command `/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/bin/python3.14 /build/source/linearmodels/_build/git_version.py` failed with status 1.

A full log can be found at /build/source/build/meson-logs/meson-log.txt

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.niworkflows
<pre>  File &quot;/nix/store/yddkj9ba011rf49rpb4r6cyim06xdwc5-python3.14-hatchling-1.29.0/lib/python3.14/site-packages/hatchling/metadata/core.py&quot;, line 265, in validate_fields
    _ = self.version
        ^^^^^^^^^^^^
  File &quot;/nix/store/yddkj9ba011rf49rpb4r6cyim06xdwc5-python3.14-hatchling-1.29.0/lib/python3.14/site-packages/hatchling/metadata/core.py&quot;, line 149, in version
    self._version = self._get_version()
                    ~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/yddkj9ba011rf49rpb4r6cyim06xdwc5-python3.14-hatchling-1.29.0/lib/python3.14/site-packages/hatchling/metadata/core.py&quot;, line 248, in _get_version
    version = self.hatch.version.cached
              ^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/yddkj9ba011rf49rpb4r6cyim06xdwc5-python3.14-hatchling-1.29.0/lib/python3.14/site-packages/hatchling/metadata/core.py&quot;, line 1456, in cached
    raise type(e)(message) from None
LookupError: Error getting the version from source `vcs`: setuptools-scm was unable to detect version for /build/source.

Make sure you&#x27;re either building from a fully intact git repository or PyPI tarballs. Most other sources (such as GitHub&#x27;s tarballs, a git checkout without the .git folder) don&#x27;t contain the necessary metadata and will not work.

For example, if you&#x27;re using pip, instead of https://github.com/user/proj/archive/master.zip use git+https://github.com/user/proj.git#egg=proj

Alternatively, set the version with the environment variable SETUPTOOLS_SCM_PRETEND_VERSION_FOR_${NORMALIZED_DIST_NAME} as described in https://setuptools-scm.readthedocs.io/en/latest/config/

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
