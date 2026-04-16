From: "staslyakhov" <staslyakhov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec1,chipsec: archive chipsec1; chipsec 1.13.20 -> 2.0.2
Date: Thu, 16 Apr 2026 05:27:50 +0000
Message-ID: <510210.c4257581082@nixpkgs.nixlore.dev>
In-Reply-To: <510210@nixpkgs.nixlore.dev>
References: <510210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510210#issuecomment-4257581082
X-GitHub-Login: staslyakhov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510210`
Commit: [`44028ac6443e0dfaf9b552520c359afe7f78102e`](https://github.com/NixOS/nixpkgs/commit/44028ac6443e0dfaf9b552520c359afe7f78102e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44028ac6443e0dfaf9b552520c359afe7f78102e..pull/510210/head))
Merge: [`5b98ea3e3beb42f7f0aa23219db09398b227dd3f`](https://github.com/NixOS/nixpkgs/commit/5b98ea3e3beb42f7f0aa23219db09398b227dd3f)

Logs: https://github.com/staslyakhov/nixpkgs-review-gha/actions/runs/24490753860

---
### `x86_64-linux`

  :white_check_mark: 48 packages built:

- chipsec
- chipsec.dist
- chipsec1
- chipsec1.dist
- linuxKernel.packages.linux_5_10.chipsec
- linuxKernel.packages.linux_5_10.chipsec.dist
- linuxKernel.packages.linux_5_10.chipsec1
- linuxKernel.packages.linux_5_10.chipsec1.dist
- linuxKernel.packages.linux_5_15.chipsec
- linuxKernel.packages.linux_5_15.chipsec.dist
- linuxKernel.packages.linux_5_15.chipsec1
- linuxKernel.packages.linux_5_15.chipsec1.dist
- linuxKernel.packages.linux_6_1.chipsec
- linuxKernel.packages.linux_6_1.chipsec.dist
- linuxKernel.packages.linux_6_1.chipsec1
- linuxKernel.packages.linux_6_1.chipsec1.dist
- linuxKernel.packages.linux_6_12.chipsec
- linuxKernel.packages.linux_6_12.chipsec.dist
- linuxKernel.packages.linux_6_12.chipsec1
- linuxKernel.packages.linux_6_12.chipsec1.dist
- linuxPackages.chipsec (linuxKernel.packages.linux_6_18.chipsec)
- linuxPackages.chipsec.dist (linuxKernel.packages.linux_6_18.chipsec.dist)
- linuxPackages.chipsec1 (linuxKernel.packages.linux_6_18.chipsec1)
- linuxPackages.chipsec1.dist (linuxKernel.packages.linux_6_18.chipsec1.dist)
- linuxKernel.packages.linux_6_19.chipsec
- linuxKernel.packages.linux_6_19.chipsec.dist
- linuxKernel.packages.linux_6_19.chipsec1
- linuxKernel.packages.linux_6_19.chipsec1.dist
- linuxKernel.packages.linux_6_6.chipsec
- linuxKernel.packages.linux_6_6.chipsec.dist
- linuxKernel.packages.linux_6_6.chipsec1
- linuxKernel.packages.linux_6_6.chipsec1.dist
- linuxPackages_latest.chipsec (linuxKernel.packages.linux_7_0.chipsec)
- linuxPackages_latest.chipsec.dist (linuxKernel.packages.linux_7_0.chipsec.dist)
- linuxPackages_latest.chipsec1 (linuxKernel.packages.linux_7_0.chipsec1)
- linuxPackages_latest.chipsec1.dist (linuxKernel.packages.linux_7_0.chipsec1.dist)
- linuxPackages_xanmod.chipsec (linuxKernel.packages.linux_xanmod.chipsec)
- linuxPackages_xanmod.chipsec.dist (linuxKernel.packages.linux_xanmod.chipsec.dist)
- linuxPackages_xanmod.chipsec1 (linuxKernel.packages.linux_xanmod.chipsec1)
- linuxPackages_xanmod.chipsec1.dist (linuxKernel.packages.linux_xanmod.chipsec1.dist)
- linuxPackages_xanmod_latest.chipsec (linuxKernel.packages.linux_xanmod_latest.chipsec, linuxPackages_xanmod_stable.chipsec)
- linuxPackages_xanmod_latest.chipsec.dist (linuxKernel.packages.linux_xanmod_latest.chipsec.dist, linuxPackages_xanmod_stable.chipsec.dist)
- linuxPackages_xanmod_latest.chipsec1 (linuxKernel.packages.linux_xanmod_latest.chipsec1, linuxPackages_xanmod_stable.chipsec1)
- linuxPackages_xanmod_latest.chipsec1.dist (linuxKernel.packages.linux_xanmod_latest.chipsec1.dist, linuxPackages_xanmod_stable.chipsec1.dist)
- linuxPackages_zen.chipsec (linuxKernel.packages.linux_zen.chipsec)
- linuxPackages_zen.chipsec.dist (linuxKernel.packages.linux_zen.chipsec.dist)
- linuxPackages_zen.chipsec1 (linuxKernel.packages.linux_zen.chipsec1)
- linuxPackages_zen.chipsec1.dist (linuxKernel.packages.linux_zen.chipsec1.dist)

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- chipsec
- chipsec.dist
- chipsec1
- chipsec1.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- chipsec
- chipsec.dist

  :white_check_mark: 2 packages built:

- chipsec1
- chipsec1.dist

---

Error logs: `x86_64-darwin`

chipsec
<pre>FAILED tests/software/test_desc.py::TestDescChipsecUtil::test_gdt - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/software/test_msr.py::TestMSRChipsecUtil::test_msr - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/software/test_platform.py::TestPlatformChipsecUtil::test_platform - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/software/test_reg.py::TestRegChipsecUtil::test_reg_get_control - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/software/test_reg.py::TestRegChipsecUtil::test_reg_read - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/software/test_reg.py::TestRegChipsecUtil::test_reg_read_field - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/software/test_reg.py::TestRegChipsecUtil::test_reg_read_field1 - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/software/test_tpm_eventlog.py::TestTpmEventLogChipsecUtil::test_tpm_eventlog_basic - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/software/test_tpm_eventlog.py::TestTpmEventLogChipsecUtil::test_tpm_eventlog_firmware_blob - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_acpi_facp_list - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_acpi_rsdt_list - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_acpi_xsdt_list - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_mismatch_dsdt_x_dsdt_error - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_mismatch_dsdt_x_dsdt_ok_dsdt_zero - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_mismatch_dsdt_x_dsdt_ok_x_dsdt_zero - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_no_x_dsdt - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_parse_multi_table - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_show_dsdt - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/spi_cmd/test_spi_cmd.py::TestSPIChipsecUtil2::test_spi_dump - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
================== 21 failed, 281 passed, 6 skipped in 47.92s ==================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- chipsec
- chipsec.dist

  :white_check_mark: 2 packages built:

- chipsec1
- chipsec1.dist

---

Error logs: `aarch64-darwin`

chipsec
<pre>FAILED tests/software/test_desc.py::TestDescChipsecUtil::test_gdt - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/software/test_msr.py::TestMSRChipsecUtil::test_msr - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/software/test_platform.py::TestPlatformChipsecUtil::test_platform - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/software/test_reg.py::TestRegChipsecUtil::test_reg_get_control - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/software/test_reg.py::TestRegChipsecUtil::test_reg_read - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/software/test_reg.py::TestRegChipsecUtil::test_reg_read_field - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/software/test_reg.py::TestRegChipsecUtil::test_reg_read_field1 - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/software/test_tpm_eventlog.py::TestTpmEventLogChipsecUtil::test_tpm_eventlog_basic - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/software/test_tpm_eventlog.py::TestTpmEventLogChipsecUtil::test_tpm_eventlog_firmware_blob - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_acpi_facp_list - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_acpi_rsdt_list - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_acpi_xsdt_list - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_mismatch_dsdt_x_dsdt_error - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_mismatch_dsdt_x_dsdt_ok_dsdt_zero - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_mismatch_dsdt_x_dsdt_ok_x_dsdt_zero - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_no_x_dsdt - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_parse_multi_table - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_show_dsdt - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
FAILED tests/utilcmd/spi_cmd/test_spi_cmd.py::TestSPIChipsecUtil2::test_spi_dump - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/chipsec/util-2026Apr16...
================== 21 failed, 281 passed, 6 skipped in 21.51s ==================</pre>
