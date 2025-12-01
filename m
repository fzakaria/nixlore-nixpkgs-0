From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: disable autologs by default
Date: Mon, 01 Dec 2025 13:02:00 +0000
Message-ID: <466799.c3596442407@nixpkgs.nixlore.dev>
In-Reply-To: <466799@nixpkgs.nixlore.dev>
References: <466799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466799#issuecomment-3596442407
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466799`
Commit: [`15385b1800cdf431267e11913b11af5d0a27406c`](https://github.com/NixOS/nixpkgs/commit/15385b1800cdf431267e11913b11af5d0a27406c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15385b1800cdf431267e11913b11af5d0a27406c..pull/466799/head))
Merge: [`e894206fc9d6fd01a7476c339545a7b3163a6953`](https://github.com/NixOS/nixpkgs/commit/e894206fc9d6fd01a7476c339545a7b3163a6953)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/19823065827

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- chipsec
- chipsec.dist
- linuxKernel.packages.linux_5_10.chipsec
- linuxKernel.packages.linux_5_10.chipsec.dist
- linuxKernel.packages.linux_5_15.chipsec
- linuxKernel.packages.linux_5_15.chipsec.dist
- linuxKernel.packages.linux_6_1.chipsec
- linuxKernel.packages.linux_6_1.chipsec.dist
- linuxPackages.chipsec (linuxKernel.packages.linux_6_12.chipsec)
- linuxPackages.chipsec.dist (linuxKernel.packages.linux_6_12.chipsec.dist)
- linuxKernel.packages.linux_hardened.chipsec (linuxKernel.packages.linux_6_12_hardened.chipsec)
- linuxKernel.packages.linux_hardened.chipsec.dist (linuxKernel.packages.linux_6_12_hardened.chipsec.dist)
- linuxPackages_latest.chipsec (linuxKernel.packages.linux_6_17.chipsec)
- linuxPackages_latest.chipsec.dist (linuxKernel.packages.linux_6_17.chipsec.dist)
- linuxKernel.packages.linux_6_6.chipsec
- linuxKernel.packages.linux_6_6.chipsec.dist
- linuxPackages_lqx.chipsec (linuxKernel.packages.linux_lqx.chipsec)
- linuxPackages_lqx.chipsec.dist (linuxKernel.packages.linux_lqx.chipsec.dist)
- linuxPackages_xanmod.chipsec (linuxKernel.packages.linux_xanmod.chipsec)
- linuxPackages_xanmod.chipsec.dist (linuxKernel.packages.linux_xanmod.chipsec.dist)
- linuxPackages_xanmod_latest.chipsec (linuxKernel.packages.linux_xanmod_latest.chipsec, linuxPackages_xanmod_stable.chipsec)
- linuxPackages_xanmod_latest.chipsec.dist (linuxKernel.packages.linux_xanmod_latest.chipsec.dist, linuxPackages_xanmod_stable.chipsec.dist)
- linuxPackages_zen.chipsec (linuxKernel.packages.linux_zen.chipsec)
- linuxPackages_zen.chipsec.dist (linuxKernel.packages.linux_zen.chipsec.dist)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- chipsec
- chipsec.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- chipsec
- chipsec.dist

---

Error logs: `x86_64-darwin`

chipsec
<pre>=========================== short test summary info ============================
FAILED tests/software/test_desc.py::TestDescChipsecUtil::test_gdt - AssertionError: b&#x27;# of entries    : 4&#x27; not found in b&#x27;&#x27;
FAILED tests/software/test_msr.py::TestMSRChipsecUtil::test_msr - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)EAX\\s*[:=]\\s*00001234($|\\W)...
FAILED tests/software/test_reg.py::TestRegChipsecUtil::test_reg_get_control - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)FlashLockDown\\s*[:=]\\s*0x0($...
FAILED tests/software/test_reg.py::TestRegChipsecUtil::test_reg_read - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)PCI0.0.0_VID\\s*[:=]\\s*0x8086...
FAILED tests/software/test_reg.py::TestRegChipsecUtil::test_reg_read_field - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)PCI0.0.0_TOUUD.LOCK\\s*[:=]\\s...
FAILED tests/software/test_reg.py::TestRegChipsecUtil::test_reg_read_field1 - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)PCI0.0.0_TOUUD.LOCK\\s*[:=]\\s...
FAILED tests/software/test_spi.py::TestSPIChipsecUtil::test_spi_info - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)BC\\s*[:=]\\s*0xDEADBEEF($|\\W...
FAILED tests/software/test_tpm_eventlog.py::TestTpmEventLogChipsecUtil::test_tpm_eventlog_basic - AssertionError: b&#x27;EV_PREBOOT_CERT&#x27; not found in b&#x27;&#x27;
FAILED tests/software/test_tpm_eventlog.py::TestTpmEventLogChipsecUtil::test_tpm_eventlog_firmware_blob - AssertionError: b&#x27;EV_EFI_PLATFORM_FIRMWARE_BLOB&#x27; not found in b&#x27;&#x27;
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_acpi_facp_list - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)DSDT\\s*[:=]\\s*0x00000000($|\...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_acpi_rsdt_list - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)ABCD\\s*[:=]\\s*0x000000000000...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_acpi_xsdt_list - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)EFGH\\s*[:=]\\s*0x000000000000...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_mismatch_dsdt_x_dsdt_error - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)DSDT\\s*[:=]\\s*0x00000400($|\...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_mismatch_dsdt_x_dsdt_ok_dsdt_zero - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)DSDT\\s*[:=]\\s*0x00000000($|\...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_mismatch_dsdt_x_dsdt_ok_x_dsdt_zero - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)DSDT\\s*[:=]\\s*0x00000400($|\...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_no_x_dsdt - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)DSDT\\s*[:=]\\s*0x00000400($|\...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_parse_multi_table - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)SSDT\\s*[:=]\\s*0x000000000000...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_show_dsdt - AssertionError: b&#x27;OEMDSD&#x27; not found in b&#x27;&#x27;
============= 18 failed, 273 passed, 6 skipped in 84.06s (0:01:24) =============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- chipsec
- chipsec.dist

---

Error logs: `aarch64-darwin`

chipsec
<pre>=========================== short test summary info ============================
FAILED tests/software/test_desc.py::TestDescChipsecUtil::test_gdt - AssertionError: b&#x27;# of entries    : 4&#x27; not found in b&#x27;&#x27;
FAILED tests/software/test_msr.py::TestMSRChipsecUtil::test_msr - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)EAX\\s*[:=]\\s*00001234($|\\W)...
FAILED tests/software/test_reg.py::TestRegChipsecUtil::test_reg_get_control - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)FlashLockDown\\s*[:=]\\s*0x0($...
FAILED tests/software/test_reg.py::TestRegChipsecUtil::test_reg_read - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)PCI0.0.0_VID\\s*[:=]\\s*0x8086...
FAILED tests/software/test_reg.py::TestRegChipsecUtil::test_reg_read_field - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)PCI0.0.0_TOUUD.LOCK\\s*[:=]\\s...
FAILED tests/software/test_reg.py::TestRegChipsecUtil::test_reg_read_field1 - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)PCI0.0.0_TOUUD.LOCK\\s*[:=]\\s...
FAILED tests/software/test_spi.py::TestSPIChipsecUtil::test_spi_info - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)BC\\s*[:=]\\s*0xDEADBEEF($|\\W...
FAILED tests/software/test_tpm_eventlog.py::TestTpmEventLogChipsecUtil::test_tpm_eventlog_basic - AssertionError: b&#x27;EV_PREBOOT_CERT&#x27; not found in b&#x27;&#x27;
FAILED tests/software/test_tpm_eventlog.py::TestTpmEventLogChipsecUtil::test_tpm_eventlog_firmware_blob - AssertionError: b&#x27;EV_EFI_PLATFORM_FIRMWARE_BLOB&#x27; not found in b&#x27;&#x27;
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_acpi_facp_list - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)DSDT\\s*[:=]\\s*0x00000000($|\...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_acpi_rsdt_list - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)ABCD\\s*[:=]\\s*0x000000000000...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_acpi_xsdt_list - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)EFGH\\s*[:=]\\s*0x000000000000...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_mismatch_dsdt_x_dsdt_error - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)DSDT\\s*[:=]\\s*0x00000400($|\...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_mismatch_dsdt_x_dsdt_ok_dsdt_zero - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)DSDT\\s*[:=]\\s*0x00000000($|\...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_mismatch_dsdt_x_dsdt_ok_x_dsdt_zero - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)DSDT\\s*[:=]\\s*0x00000400($|\...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_no_x_dsdt - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)DSDT\\s*[:=]\\s*0x00000400($|\...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_parse_multi_table - AssertionError: Regex didn&#x27;t match: b&#x27;(^|\\W)SSDT\\s*[:=]\\s*0x000000000000...
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_show_dsdt - AssertionError: b&#x27;OEMDSD&#x27; not found in b&#x27;&#x27;
================== 18 failed, 273 passed, 6 skipped in 34.65s ==================</pre>
