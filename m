From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cot, pythonPackages.cot
Date: Sat, 01 Aug 2026 22:37:17 +0000
Message-ID: <548249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548249
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix-build -A cot`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/340067488

### Relevant log output
```console
==================================== ERRORS ====================================
_____________ ERROR collecting COT/commands/tests/test_add_disk.py _____________
ImportError while importing test module '/build/cot-2.2.1/COT/commands/tests/test_add_disk.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
_____________ ERROR collecting COT/commands/tests/test_add_file.py _____________
ImportError while importing test module '/build/cot-2.2.1/COT/commands/tests/test_add_file.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
_____________ ERROR collecting COT/commands/tests/test_command.py ______________
ImportError while importing test module '/build/cot-2.2.1/COT/commands/tests/test_command.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
______________ ERROR collecting COT/commands/tests/test_deploy.py ______________
ImportError while importing test module '/build/cot-2.2.1/COT/commands/tests/test_deploy.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
___________ ERROR collecting COT/commands/tests/test_deploy_esxi.py ____________
ImportError while importing test module '/build/cot-2.2.1/COT/commands/tests/test_deploy_esxi.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
_____________ ERROR collecting COT/commands/tests/test_doctests.py _____________
ImportError while importing test module '/build/cot-2.2.1/COT/commands/tests/test_doctests.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
__________ ERROR collecting COT/commands/tests/test_edit_hardware.py ___________
ImportError while importing test module '/build/cot-2.2.1/COT/commands/tests/test_edit_hardware.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
___________ ERROR collecting COT/commands/tests/test_edit_product.py ___________
ImportError while importing test module '/build/cot-2.2.1/COT/commands/tests/test_edit_product.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
_________ ERROR collecting COT/commands/tests/test_edit_properties.py __________
ImportError while importing test module '/build/cot-2.2.1/COT/commands/tests/test_edit_properties.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
_______________ ERROR collecting COT/commands/tests/test_info.py _______________
ImportError while importing test module '/build/cot-2.2.1/COT/commands/tests/test_info.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
__________ ERROR collecting COT/commands/tests/test_inject_config.py ___________
ImportError while importing test module '/build/cot-2.2.1/COT/commands/tests/test_inject_config.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
_________ ERROR collecting COT/commands/tests/test_install_helpers.py __________
ImportError while importing test module '/build/cot-2.2.1/COT/commands/tests/test_install_helpers.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
___________ ERROR collecting COT/commands/tests/test_remove_file.py ____________
ImportError while importing test module '/build/cot-2.2.1/COT/commands/tests/test_remove_file.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
_________ ERROR collecting COT/disks/tests/test_disk_representation.py _________
ImportError while importing test module '/build/cot-2.2.1/COT/disks/tests/test_disk_representation.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/disks/tests/test_disk_representation.py:23: in <module>
    from COT.tests import COTTestCase
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
_________________ ERROR collecting COT/disks/tests/test_iso.py _________________
ImportError while importing test module '/build/cot-2.2.1/COT/disks/tests/test_iso.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/disks/tests/test_iso.py:23: in <module>
    from COT.tests import COTTestCase
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
________________ ERROR collecting COT/disks/tests/test_qcow2.py ________________
ImportError while importing test module '/build/cot-2.2.1/COT/disks/tests/test_qcow2.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/disks/tests/test_qcow2.py:25: in <module>
    from COT.tests import COTTestCase
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
_________________ ERROR collecting COT/disks/tests/test_raw.py _________________
ImportError while importing test module '/build/cot-2.2.1/COT/disks/tests/test_raw.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/disks/tests/test_raw.py:25: in <module>
    from COT.tests import COTTestCase
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
________________ ERROR collecting COT/disks/tests/test_vmdk.py _________________
ImportError while importing test module '/build/cot-2.2.1/COT/disks/tests/test_vmdk.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/disks/tests/test_vmdk.py:25: in <module>
    from COT.tests import COTTestCase
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
______________ ERROR collecting COT/helpers/tests/test_fatdisk.py ______________
ImportError while importing test module '/build/cot-2.2.1/COT/helpers/tests/test_fatdisk.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/helpers/tests/test_fatdisk.py:25: in <module>
    from COT.helpers.tests.test_helper import HelperTestCase
COT/helpers/tests/test_helper.py:28: in <module>
    from COT.ui import UI
COT/ui/__init__.py:36: in <module>
    from .cli import CLI
COT/ui/cli.py:50: in <module>
    from COT.commands import command_classes
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
____________ ERROR collecting COT/helpers/tests/test_genisoimage.py ____________
ImportError while importing test module '/build/cot-2.2.1/COT/helpers/tests/test_genisoimage.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/helpers/tests/test_genisoimage.py:24: in <module>
    from COT.helpers.tests.test_helper import HelperTestCase
COT/helpers/tests/test_helper.py:28: in <module>
    from COT.ui import UI
COT/ui/__init__.py:36: in <module>
    from .cli import CLI
COT/ui/cli.py:50: in <module>
    from COT.commands import command_classes
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
______________ ERROR collecting COT/helpers/tests/test_helper.py _______________
ImportError while importing test module '/build/cot-2.2.1/COT/helpers/tests/test_helper.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/helpers/tests/test_helper.py:28: in <module>
    from COT.ui import UI
COT/ui/__init__.py:36: in <module>
    from .cli import CLI
COT/ui/cli.py:50: in <module>
    from COT.commands import command_classes
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
______________ ERROR collecting COT/helpers/tests/test_isoinfo.py ______________
ImportError while importing test module '/build/cot-2.2.1/COT/helpers/tests/test_isoinfo.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/helpers/tests/test_isoinfo.py:23: in <module>
    from COT.helpers.tests.test_helper import HelperTestCase
COT/helpers/tests/test_helper.py:28: in <module>
    from COT.ui import UI
COT/ui/__init__.py:36: in <module>
    from .cli import CLI
COT/ui/cli.py:50: in <module>
    from COT.commands import command_classes
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
______________ ERROR collecting COT/helpers/tests/test_mkisofs.py ______________
ImportError while importing test module '/build/cot-2.2.1/COT/helpers/tests/test_mkisofs.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/helpers/tests/test_mkisofs.py:25: in <module>
    from COT.helpers.tests.test_helper import HelperTestCase
COT/helpers/tests/test_helper.py:28: in <module>
    from COT.ui import UI
COT/ui/__init__.py:36: in <module>
    from .cli import CLI
COT/ui/cli.py:50: in <module>
    from COT.commands import command_classes
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
______________ ERROR collecting COT/helpers/tests/test_ovftool.py ______________
ImportError while importing test module '/build/cot-2.2.1/COT/helpers/tests/test_ovftool.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/helpers/tests/test_ovftool.py:21: in <module>
    from COT.helpers.tests.test_helper import HelperTestCase
COT/helpers/tests/test_helper.py:28: in <module>
    from COT.ui import UI
COT/ui/__init__.py:36: in <module>
    from .cli import CLI
COT/ui/cli.py:50: in <module>
    from COT.commands import command_classes
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
_____________ ERROR collecting COT/helpers/tests/test_qemu_img.py ______________
ImportError while importing test module '/build/cot-2.2.1/COT/helpers/tests/test_qemu_img.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/helpers/tests/test_qemu_img.py:22: in <module>
    from COT.helpers.tests.test_helper import HelperTestCase
COT/helpers/tests/test_helper.py:28: in <module>
    from COT.ui import UI
COT/ui/__init__.py:36: in <module>
    from .cli import CLI
COT/ui/cli.py:50: in <module>
    from COT.commands import command_classes
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
_____________ ERROR collecting COT/helpers/tests/test_vmdktool.py ______________
ImportError while importing test module '/build/cot-2.2.1/COT/helpers/tests/test_vmdktool.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/helpers/tests/test_vmdktool.py:24: in <module>
    from COT.helpers.tests.test_helper import HelperTestCase
COT/helpers/tests/test_helper.py:28: in <module>
    from COT.ui import UI
COT/ui/__init__.py:36: in <module>
    from .cli import CLI
COT/ui/cli.py:50: in <module>
    from COT.commands import command_classes
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
______________ ERROR collecting COT/helpers/tests/test_xorriso.py ______________
ImportError while importing test module '/build/cot-2.2.1/COT/helpers/tests/test_xorriso.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/helpers/tests/test_xorriso.py:24: in <module>
    from COT.helpers.tests.test_helper import HelperTestCase
COT/helpers/tests/test_helper.py:28: in <module>
    from COT.ui import UI
COT/ui/__init__.py:36: in <module>
    from .cli import CLI
COT/ui/cli.py:50: in <module>
    from COT.commands import command_classes
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
__________ ERROR collecting COT/platforms/tests/test_cisco_c9800cl.py __________
ImportError while importing test module '/build/cot-2.2.1/COT/platforms/tests/test_cisco_c9800cl.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/platforms/tests/__init__.py:15: in <module>
    from COT.tests import COTTestCase
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
_________ ERROR collecting COT/platforms/tests/test_cisco_csr1000v.py __________
ImportError while importing test module '/build/cot-2.2.1/COT/platforms/tests/test_cisco_csr1000v.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/platforms/tests/__init__.py:15: in <module>
    from COT.tests import COTTestCase
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
___________ ERROR collecting COT/platforms/tests/test_cisco_iosv.py ____________
ImportError while importing test module '/build/cot-2.2.1/COT/platforms/tests/test_cisco_iosv.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/platforms/tests/__init__.py:15: in <module>
    from COT.tests import COTTestCase
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
__________ ERROR collecting COT/platforms/tests/test_cisco_iosxrv.py ___________
ImportError while importing test module '/build/cot-2.2.1/COT/platforms/tests/test_cisco_iosxrv.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/platforms/tests/__init__.py:15: in <module>
    from COT.tests import COTTestCase
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
________ ERROR collecting COT/platforms/tests/test_cisco_iosxrv_9000.py ________
ImportError while importing test module '/build/cot-2.2.1/COT/platforms/tests/test_cisco_iosxrv_9000.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/platforms/tests/__init__.py:15: in <module>
    from COT.tests import COTTestCase
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
________ ERROR collecting COT/platforms/tests/test_cisco_nexus_9000v.py ________
ImportError while importing test module '/build/cot-2.2.1/COT/platforms/tests/test_cisco_nexus_9000v.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/platforms/tests/__init__.py:15: in <module>
    from COT.tests import COTTestCase
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
___________ ERROR collecting COT/platforms/tests/test_cisco_nxosv.py ___________
ImportError while importing test module '/build/cot-2.2.1/COT/platforms/tests/test_cisco_nxosv.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/platforms/tests/__init__.py:15: in <module>
    from COT.tests import COTTestCase
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
____________ ERROR collecting COT/platforms/tests/test_platform.py _____________
ImportError while importing test module '/build/cot-2.2.1/COT/platforms/tests/test_platform.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/platforms/tests/__init__.py:15: in <module>
    from COT.tests import COTTestCase
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
______________ ERROR collecting COT/tests/test_data_validation.py ______________
ImportError while importing test module '/build/cot-2.2.1/COT/tests/test_data_validation.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
_________________ ERROR collecting COT/tests/test_doctests.py __________________
ImportError while importing test module '/build/cot-2.2.1/COT/tests/test_doctests.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
______________ ERROR collecting COT/tests/test_file_reference.py _______________
ImportError while importing test module '/build/cot-2.2.1/COT/tests/test_file_reference.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
_________________ ERROR collecting COT/tests/test_utilities.py _________________
ImportError while importing test module '/build/cot-2.2.1/COT/tests/test_utilities.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
_________________ ERROR collecting COT/tests/test_xml_file.py __________________
ImportError while importing test module '/build/cot-2.2.1/COT/tests/test_xml_file.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
__________________ ERROR collecting COT/ui/tests/test_cli.py ___________________
ImportError while importing test module '/build/cot-2.2.1/COT/ui/tests/test_cli.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/ui/__init__.py:36: in <module>
    from .cli import CLI
COT/ui/cli.py:50: in <module>
    from COT.commands import command_classes
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
________________ ERROR collecting COT/ui/tests/test_doctests.py ________________
ImportError while importing test module '/build/cot-2.2.1/COT/ui/tests/test_doctests.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/ui/__init__.py:36: in <module>
    from .cli import CLI
COT/ui/cli.py:50: in <module>
    from COT.commands import command_classes
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
___________________ ERROR collecting COT/ui/tests/test_ui.py ___________________
ImportError while importing test module '/build/cot-2.2.1/COT/ui/tests/test_ui.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/ui/__init__.py:36: in <module>
    from .cli import CLI
COT/ui/cli.py:50: in <module>
    from COT.commands import command_classes
COT/commands/__init__.py:60: in <module>
    from .install_helpers import COTInstallHelpers
COT/commands/install_helpers.py:27: in <module>
    from pkg_resources import resource_listdir, resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
________ ERROR collecting COT/vm_description/ovf/tests/test_hardware.py ________
ImportError while importing test module '/build/cot-2.2.1/COT/vm_description/ovf/tests/test_hardware.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/vm_description/ovf/tests/test_hardware.py:17: in <module>
    from COT.tests import COTTestCase
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
__________ ERROR collecting COT/vm_description/ovf/tests/test_item.py __________
ImportError while importing test module '/build/cot-2.2.1/COT/vm_description/ovf/tests/test_item.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/vm_description/ovf/tests/test_item.py:23: in <module>
    from COT.tests import COTTestCase
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
__________ ERROR collecting COT/vm_description/ovf/tests/test_ovf.py ___________
ImportError while importing test module '/build/cot-2.2.1/COT/vm_description/ovf/tests/test_ovf.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/vm_description/ovf/tests/test_ovf.py:29: in <module>
    from COT.tests import COTTestCase
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
_______ ERROR collecting COT/vm_description/ovf/tests/test_utilities.py ________
ImportError while importing test module '/build/cot-2.2.1/COT/vm_description/ovf/tests/test_utilities.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/vm_description/ovf/tests/test_utilities.py:23: in <module>
    from COT.tests import COTTestCase
COT/tests/__init__.py:15: in <module>
    from .cot_testcase import COTTestCase
COT/tests/cot_testcase.py:33: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
_______ ERROR collecting COT/vm_description/tests/test_vm_description.py _______
ImportError while importing test module '/build/cot-2.2.1/COT/vm_description/tests/test_vm_description.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
COT/vm_description/tests/test_vm_description.py:18: in <module>
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named 'pkg_resources'
=========================== short test summary info ============================
ERROR COT/commands/tests/test_add_disk.py
ERROR COT/commands/tests/test_add_file.py
ERROR COT/commands/tests/test_command.py
ERROR COT/commands/tests/test_deploy.py
ERROR COT/commands/tests/test_deploy_esxi.py
ERROR COT/commands/tests/test_doctests.py
ERROR COT/commands/tests/test_edit_hardware.py
ERROR COT/commands/tests/test_edit_product.py
ERROR COT/commands/tests/test_edit_properties.py
ERROR COT/commands/tests/test_info.py
ERROR COT/commands/tests/test_inject_config.py
ERROR COT/commands/tests/test_install_helpers.py
ERROR COT/commands/tests/test_remove_file.py
ERROR COT/disks/tests/test_disk_representation.py
ERROR COT/disks/tests/test_iso.py
ERROR COT/disks/tests/test_qcow2.py
ERROR COT/disks/tests/test_raw.py
ERROR COT/disks/tests/test_vmdk.py
ERROR COT/helpers/tests/test_fatdisk.py
ERROR COT/helpers/tests/test_genisoimage.py
ERROR COT/helpers/tests/test_helper.py
ERROR COT/helpers/tests/test_isoinfo.py
ERROR COT/helpers/tests/test_mkisofs.py
ERROR COT/helpers/tests/test_ovftool.py
ERROR COT/helpers/tests/test_qemu_img.py
ERROR COT/helpers/tests/test_vmdktool.py
ERROR COT/helpers/tests/test_xorriso.py
ERROR COT/platforms/tests/test_cisco_c9800cl.py
ERROR COT/platforms/tests/test_cisco_csr1000v.py
ERROR COT/platforms/tests/test_cisco_iosv.py
ERROR COT/platforms/tests/test_cisco_iosxrv.py
ERROR COT/platforms/tests/test_cisco_iosxrv_9000.py
ERROR COT/platforms/tests/test_cisco_nexus_9000v.py
ERROR COT/platforms/tests/test_cisco_nxosv.py
ERROR COT/platforms/tests/test_platform.py
ERROR COT/tests/test_data_validation.py
ERROR COT/tests/test_doctests.py
ERROR COT/tests/test_file_reference.py
ERROR COT/tests/test_utilities.py
ERROR COT/tests/test_xml_file.py
ERROR COT/ui/tests/test_cli.py
ERROR COT/ui/tests/test_doctests.py
ERROR COT/ui/tests/test_ui.py
ERROR COT/vm_description/ovf/tests/test_hardware.py
ERROR COT/vm_description/ovf/tests/test_item.py
ERROR COT/vm_description/ovf/tests/test_ovf.py
ERROR COT/vm_description/ovf/tests/test_utilities.py
ERROR COT/vm_description/tests/test_vm_description.py
!!!!!!!!!!!!!!!!!!! Interrupted: 48 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 48 errors in 0.86s ==============================
error: Cannot build '/nix/store/rc3x3hzflw8w3qsihan5yfdaa2qnqiym-python3.14-cot-2.2.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/fz21ry2f84lvqj9z85ks4ad8l3zpsj8q-python3.14-cot-2.2.1
         /nix/store/n4sa5hmfrk0npa49x5sqp1r1cv2wcdb4-python3.14-cot-2.2.1-dist
       Last 25 log lines:
       > ERROR COT/helpers/tests/test_vmdktool.py
       > ERROR COT/helpers/tests/test_xorriso.py
       > ERROR COT/platforms/tests/test_cisco_c9800cl.py
       > ERROR COT/platforms/tests/test_cisco_csr1000v.py
       > ERROR COT/platforms/tests/test_cisco_iosv.py
       > ERROR COT/platforms/tests/test_cisco_iosxrv.py
       > ERROR COT/platforms/tests/test_cisco_iosxrv_9000.py
       > ERROR COT/platforms/tests/test_cisco_nexus_9000v.py
       > ERROR COT/platforms/tests/test_cisco_nxosv.py
       > ERROR COT/platforms/tests/test_platform.py
       > ERROR COT/tests/test_data_validation.py
       > ERROR COT/tests/test_doctests.py
       > ERROR COT/tests/test_file_reference.py
       > ERROR COT/tests/test_utilities.py
       > ERROR COT/tests/test_xml_file.py
       > ERROR COT/ui/tests/test_cli.py
       > ERROR COT/ui/tests/test_doctests.py
       > ERROR COT/ui/tests/test_ui.py
       > ERROR COT/vm_description/ovf/tests/test_hardware.py
       > ERROR COT/vm_description/ovf/tests/test_item.py
       > ERROR COT/vm_description/ovf/tests/test_ovf.py
       > ERROR COT/vm_description/ovf/tests/test_utilities.py
       > ERROR COT/vm_description/tests/test_vm_description.py
       > !!!!!!!!!!!!!!!!!!! Interrupted: 48 errors during collection !!!!!!!!!!!!!!!!!!!
       > ============================== 48 errors in 0.86s ==============================
       For full logs, run:
         nix log /nix/store/rc3x3hzflw8w3qsihan5yfdaa2qnqiym-python3.14-cot-2.2.1.drv
```
### Additional context

-

### System metadata

-

### Notify maintainers

@evanjs

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548249
