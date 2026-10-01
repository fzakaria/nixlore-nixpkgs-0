From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 11.1.1 -> 11.1.2
Date: Thu, 01 Oct 2026 02:49:43 +0000
Message-ID: <568777.c5923739457@nixpkgs.nixlore.dev>
In-Reply-To: <568777@nixpkgs.nixlore.dev>
References: <568777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568777#issuecomment-5923739457
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568777`
Commit: `fa4104a581d270ad5a0095b5d6454c9fe1243de8`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- cloud-init
- prowler
- qemu_full

  ✅ 130 packages built:

- cloud-utils
- alpine-make-vm-image
- OVMFFull
- goldboot
- lima
- lima-full
- kata-runtime
- debos
- cot
- mkosi-full
- colima
- ocamlPackages.ocaml-solo5 (ocamlPackages_latest.ocaml-solo5)
- open-watcom-bin
- open-watcom-bin-unwrapped
- nemu
- libguestfs-with-appliance
- libguestfs (python314Packages.guestfs)
- gnome-boxes
- guestfs-tools
- python313Packages.cot
- out-of-tree
- python313Packages.guestfs
- python313Packages.keystoneauth1
- barbicanclient
- python313Packages.openstacksdk
- python313Packages.osc-lib
- ironicclient
- python313Packages.os-client-config
- python313Packages.osc-placement
- glanceclient
- python313Packages.oslo-serialization
- python313Packages.oslo-utils
- python313Packages.oslo-log
- openstackclient
- python313Packages.python-barbicanclient
- manilaclient
- heatclient
- python313Packages.python-glanceclient
- python313Packages.python-designateclient
- python313Packages.python-heatclient
- python313Packages.python-keystoneclient
- python313Packages.python-ironicclient
- python313Packages.python-manilaclient
- python313Packages.python-cinderclient
- python313Packages.oslo-db
- python313Packages.oslo-concurrency
- python313Packages.python-octaviaclient
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.osprofiler
- magnumclient
- python313Packages.python-neutronclient
- python313Packages.python-zunclient
- neutronclient
- python313Packages.tempest
- python313Packages.python-magnumclient
- python313Packages.aodhclient
- python313Packages.python-novaclient
- python313Packages.qemu
- python313Packages.python-zaqarclient
- mistralclient
- python313Packages.python-mistralclient
- python313Packages.python-watcherclient
- openstackclient-full
- python314Packages.cot
- python313Packages.python-troveclient
- python314Packages.oslo-serialization
- python314Packages.oslo-utils
- python314Packages.oslo-log
- python314Packages.keystoneauth1
- python314Packages.openstacksdk
- python314Packages.osc-placement
- python314Packages.osc-lib
- python314Packages.oslo-db
- python314Packages.python-designateclient
- python314Packages.python-glanceclient
- python314Packages.os-client-config
- python314Packages.python-keystoneclient
- python314Packages.python-ironicclient
- python314Packages.python-barbicanclient
- python314Packages.python-manilaclient
- python314Packages.python-heatclient
- python314Packages.python-octaviaclient
- python314Packages.python-openstackclient
- python314Packages.python-swiftclient
- python314Packages.python-cinderclient
- python314Packages.python-watcherclient
- python314Packages.oslo-metrics
- python314Packages.oslo-concurrency
- python314Packages.python-zunclient
- python314Packages.python-zaqarclient
- qemu
- python314Packages.tempest
- qemu-user
- qemu-utils
- python314Packages.osprofiler
- python314Packages.python-magnumclient
- qemu_test
- python314Packages.python-mistralclient
- python314Packages.aodhclient
- python313Packages.oslo-metrics
- qemu_xen
- python314Packages.qemu
- solo5
- python314Packages.python-novaclient
- python313Packages.otcextensions
- qemu-python-utils
- python314Packages.python-neutronclient
- python314Packages.otcextensions
- qemu_kvm
- seconlay
- troveclient
- quickemu
- swiftclient
- vmctl
- watcherclient
- tests.cross.mbuffer
- zpool-auto-expand-partitions
- python314Packages.python-troveclient
- youtrack
- zunclient
- qtemu
- virt-v2v
- vagrant
- quickgui
- tests.trivial-builders.references
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.testers.lycheeLinkCheck.network
- diffoscope

---

cloud-init
<pre>tests/unittests/config/test_schema.py::TestVersionedSchemas::test_versioned_cloud_config_schema_is_valid_json[schema0-None]
tests/unittests/config/test_schema.py::TestVersionedSchemas::test_versioned_cloud_config_schema_is_valid_json[schema1-None]
tests/unittests/config/test_schema.py::TestVersionedSchemas::test_versioned_cloud_config_schema_is_valid_json[schema2-is not one of [&#x27;v1&#x27;]]
tests/unittests/config/test_schema.py::TestVersionedSchemas::test_versioned_cloud_config_schema_is_valid_json[schema3-is not of type &#x27;string&#x27;]
tests/unittests/config/test_schema.py::TestVersionedSchemas::test_versioned_cloud_config_schema_is_valid_json[schema4-None]
  /build/source/cloudinit/config/schema.py:411: DeprecationWarning: Automatically retrieving remote references can be a security vulnerability and is discouraged by the JSON Schema specifications. Relying on this behavior is deprecated and will shortly become an error. If you are sure you want to remotely retrieve your reference and that it is safe to do so, you can find instructions for doing so via referencing.Registry in the referencing documentation (https://referencing.readthedocs.org).
    all_errs = list(

tests/unittests/sources/test_cloudstack.py::TestCloudStackHostname::test_get_domainname_isc_dhclient
  /build/source/tests/unittests/sources/test_cloudstack.py:110: PytestMockWarning: Mocks returned by pytest-mock do not need to be used as context managers. The mocker fixture automatically undoes mocking at the end of a test. This warning can be ignored if it was triggered by mocking a context manager. https://pytest-mock.readthedocs.io/en/latest/usage.html#usage-as-context-manager
    with mocker.patch(

tests/unittests/sources/test_cloudstack.py::TestCloudStackHostname::test_get_hostname_fqdn_fallback
  /build/source/tests/unittests/sources/test_cloudstack.py:218: PytestMockWarning: Mocks returned by pytest-mock do not need to be used as context managers. The mocker fixture automatically undoes mocking at the end of a test. This warning can be ignored if it was triggered by mocking a context manager. https://pytest-mock.readthedocs.io/en/latest/usage.html#usage-as-context-manager
    with mocker.patch(MOD_PATH + &quot;.util.load_text_file&quot;):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unittests/config/test_schema.py::TestValidateCloudConfigSchema::test_validateconfig_schema_non_strict_emits_warnings - AssertionError: [(&#x27;cloudinit.config.schema&#x27;, 30, &quot;cloud-config failed schem...
= 1 failed, 5249 passed, 10 skipped, 39 deselected, 15 xfailed, 93 warnings in 443.66s (0:07:23) =</pre>
