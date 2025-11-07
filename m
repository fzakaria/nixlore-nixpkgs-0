From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-pkcs11: 0.9.0 -> 0.9.1
Date: Fri, 07 Nov 2025 23:40:05 +0000
Message-ID: <455347.c3505386878@nixpkgs.nixlore.dev>
In-Reply-To: <455347@nixpkgs.nixlore.dev>
References: <455347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455347#issuecomment-3505386878
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455347`
Commit: `8c2d3efebd80179a69286302b034430157b01853`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.spyder
- python313Packages.spyder.dist
- spyder
- spyder.dist

  :x: 10 packages failed to build:

- maigret
- maigret.dist
- python312Packages.pyhanko
- python312Packages.pyhanko.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist

  :white_check_mark: 81 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- esphome
- esphome.dist
- esptool
- esptool.dist
- home-assistant-component-tests.asuswrt
- home-assistant-component-tests.sftp_storage
- python312Packages.aioasuswrt
- python312Packages.aioasuswrt.dist
- python312Packages.asyncssh
- python312Packages.asyncssh.dist
- python312Packages.certomancer
- python312Packages.certomancer.dist
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-ssh
- python312Packages.dvc-ssh.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.gto
- python312Packages.gto.dist
- python312Packages.lxmf
- python312Packages.lxmf.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.nomadnet
- python312Packages.nomadnet.dist
- python312Packages.python-pkcs11
- python312Packages.python-pkcs11.dist
- python312Packages.rns
- python312Packages.rns.dist
- python312Packages.scmrepo
- python312Packages.scmrepo.dist
- python312Packages.sshfs
- python312Packages.sshfs.dist
- python313Packages.aioasuswrt
- python313Packages.aioasuswrt.dist
- python313Packages.asyncssh
- python313Packages.asyncssh.dist
- python313Packages.certomancer
- python313Packages.certomancer.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-ssh
- python313Packages.dvc-ssh.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.gto
- python313Packages.gto.dist
- python313Packages.lxmf
- python313Packages.lxmf.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.nomadnet
- python313Packages.nomadnet.dist
- python313Packages.python-pkcs11
- python313Packages.python-pkcs11.dist
- rns (python313Packages.rns)
- rns.dist (python313Packages.rns.dist)
- python313Packages.scmrepo
- python313Packages.scmrepo.dist
- python313Packages.sshfs
- python313Packages.sshfs.dist
- tpm2-pkcs11
- tpm2-pkcs11-esapi
- tpm2-pkcs11-esapi.bin
- tpm2-pkcs11-esapi.dev
- tpm2-pkcs11-fapi
- tpm2-pkcs11-fapi.bin
- tpm2-pkcs11-fapi.dev
- tpm2-pkcs11.bin
- tpm2-pkcs11.dev

---

Error logs: `x86_64-linux`

python312Packages.pyhanko
<pre>FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_untrusted[ecdsa-encrypted] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_with_system_trust[ecdsa-regular] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_with_system_trust[ecdsa-encrypted] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_untrusted[ed25519-regular] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_untrusted[ed25519-encrypted] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_with_system_trust[ed25519-regular] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_with_system_trust[ed25519-encrypted] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_untrusted[ed448-regular] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_untrusted[ed448-encrypted] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_with_system_trust[ed448-regular] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_with_system_trust[ed448-encrypted] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_with_weak_hash - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_context_config_wrong[default] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_context_config_wrong[explicit] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_context_file_not_found - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_context_malformed_cert - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_runtime.py::test_fail_read - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_runtime.py::test_fail_strict_mildly_broken - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_runtime.py::test_succeed_strict_mildly_broken_nonstrict - ValueError: I/O operation on closed file.
=== 38 failed, 1835 passed, 125 skipped, 45 deselected in 242.21s (0:04:02) ====</pre>

python313Packages.pyhanko
<pre>FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_untrusted[ecdsa-encrypted] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_with_system_trust[ecdsa-regular] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_with_system_trust[ecdsa-encrypted] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_untrusted[ed25519-regular] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_untrusted[ed25519-encrypted] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_with_system_trust[ed25519-regular] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_with_system_trust[ed25519-encrypted] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_untrusted[ed448-regular] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_untrusted[ed448-encrypted] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_with_system_trust[ed448-regular] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_with_system_trust[ed448-encrypted] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_with_weak_hash - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_context_config_wrong[default] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_context_config_wrong[explicit] - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_context_file_not_found - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_cli_validation.py::test_basic_validate_context_malformed_cert - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_runtime.py::test_fail_read - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_runtime.py::test_fail_strict_mildly_broken - ValueError: I/O operation on closed file.
FAILED pyhanko_tests/cli_tests/test_runtime.py::test_succeed_strict_mildly_broken_nonstrict - ValueError: I/O operation on closed file.
=== 38 failed, 1835 passed, 125 skipped, 45 deselected in 245.33s (0:04:05) ====</pre>
