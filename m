From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multiple security issues fixed in open5gs 2.8.0
Date: Mon, 31 Aug 2026 15:20:55 +0000
Message-ID: <558443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558443
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2457)

## [CVE-2026-78156](https://nvd.nist.gov/vuln/detail/CVE-2026-78156)

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:L/SC:L/SI:L/SA:L/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): Low (L)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
- Modified Subsequent System Impact Availability (MSA): Low (L)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)

**Open5GS S6a Authentication-Information-Request hss-s6a-path.c hss_ogs_diam_s6a_air_cb heap-based overflow**
A security vulnerability has been detected in Open5GS 2.8.0. Affected by this issue is the function hss_ogs_diam_s6a_air_cb of the file src/hss/hss-s6a-path.c of the component S6a Authentication-Information-Request Handler. Such manipulation of the argument Visited-PLMN-Id leads to heap-based buffer overflow. The attack may be performed from remote. The name of the patch is a9c82ee0b590d76a581b0580cb46b598984e2392. A patch should be applied to remediate this issue.

### References

- [VDB-394539 | Open5GS S6a Authentication-Information-Request hss-s6a-path.c hss_ogs_diam_s6a_air_cb heap-based overflow](https://vuldb.com/vuln/394539) (`vdb-entry`, `technical-description`)
- [VDB-394539 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/394539/cti) (`signature`, `permissions-required`)
- [CVE-2026-78156 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-78156) (`third-party-advisory`)
- [Submit #882951 | Open5GS 2.8.0 Heap Buffer Overflow](https://vuldb.com/submit/882951) (`third-party-advisory`)
- https://github.com/open5gs/open5gs/issues/4661 (`issue-tracking`)
- https://github.com/open5gs/open5gs/commit/a9c82ee0b590d76a581b0580cb46b598984e2392 (`patch`)
- https://github.com/open5gs/open5gs/ (`product`)

### Affected packages

- `open5gs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open5gs+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.7@nixos-26.05
  - 2.7.7@nixos-unstable
Affected package maintainers: cc @Bot-wxt1221, @xddxdd

## [CVE-2026-78158](https://nvd.nist.gov/vuln/detail/CVE-2026-78158)

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)

**Open5GS AMF UEContextReleaseRequest Path improper authorization**
A flaw has been found in Open5GS 2.8.0. This vulnerability affects unknown code of the component AMF UEContextReleaseRequest Path Handler. Executing a manipulation can lead to improper authorization. It is possible to launch the attack remotely.

### References

- [VDB-394541 | Open5GS AMF UEContextReleaseRequest Path improper authorization](https://vuldb.com/vuln/394541) (`vdb-entry`)
- [VDB-394541 | CTI Indicators (IOB, IOC, TTP)](https://vuldb.com/vuln/394541/cti) (`permissions-required`, `signature`)
- [CVE-2026-78158 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-78158) (`third-party-advisory`)
- [Submit #883023 | Open5GS v2.8.0 Improper Authorization](https://vuldb.com/submit/883023) (`third-party-advisory`)
- https://github.com/open5gs/open5gs/security/advisories/GHSA-mg8r-2cvv-xq9j (`related`)
- https://github.com/open5gs/open5gs/ (`product`)

### Affected packages

- `open5gs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open5gs+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.7@nixos-26.05
  - 2.7.7@nixos-unstable
Affected package maintainers: cc @Bot-wxt1221, @xddxdd

## [CVE-2026-82589](https://nvd.nist.gov/vuln/detail/CVE-2026-82589)

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)

**Open5GS N1-N2 Message namf-handler.c amf_namf_comm_handle_n1_n2_message_transfer denial of service**
A security flaw has been discovered in Open5GS up to 2.7.7. Impacted is the function amf_namf_comm_handle_n1_n2_message_transfer of the file src/amf/namf-handler.c of the component N1-N2 Message Handler. Performing a manipulation of the argument N1N2MessageTransferReqData.n2InfoContainer.smInfo.n2InfoContent.ngapIeType results in denial of service. The attack may be initiated remotely. The exploit has been released to the public and may be used for attacks. Upgrading to version 2.8.0 is recommended to address this issue. The patch is named abf8a836564b966b5141110fc25ed413c4f17522. It is advisable to upgrade the affected component.

### References

- [VDB-397084 | Open5GS N1-N2 Message namf-handler.c amf_namf_comm_handle_n1_n2_message_transfer denial of service](https://vuldb.com/vuln/397084) (`technical-description`, `vdb-entry`)
- [VDB-397084 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/397084/cti) (`permissions-required`, `signature`)
- [CVE-2026-82589 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-82589) (`third-party-advisory`)
- [Submit #891892 | Open5GS AMF v2.7.7 Denial of Service](https://vuldb.com/submit/891892) (`third-party-advisory`)
- https://github.com/open5gs/open5gs/issues/4396 (`issue-tracking`, `exploit`)
- https://github.com/open5gs/open5gs/commit/abf8a836564b966b5141110fc25ed413c4f17522 (`patch`)
- https://github.com/open5gs/open5gs/releases/tag/v2.8.0 (`patch`)
- https://github.com/open5gs/open5gs/ (`product`)

### Affected packages

- `open5gs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open5gs+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.7@nixos-26.05
  - 2.7.7@nixos-unstable
Affected package maintainers: cc @Bot-wxt1221, @xddxdd

## [CVE-2026-82588](https://nvd.nist.gov/vuln/detail/CVE-2026-82588)

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:X
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): Not Defined (X)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)

**Open5GS Transfer Endpoint namf-handler.c null pointer dereference**
A vulnerability was identified in Open5GS up to 2.7.7. This issue affects some unknown processing of the file src/amf/namf-handler.c of the component Transfer Endpoint. Such manipulation leads to null pointer dereference. The attack can be launched remotely. Upgrading to version 2.8.0 is capable of addressing this issue. The name of the patch is abf8a836564b966b5141110fc25ed413c4f17522. Upgrading the affected component is advised.

### References

- [VDB-397083 | Open5GS Transfer Endpoint namf-handler.c null pointer dereference](https://vuldb.com/vuln/397083) (`vdb-entry`)
- [VDB-397083 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/397083/cti) (`permissions-required`, `signature`)
- [CVE-2026-82588 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-82588) (`third-party-advisory`)
- [Submit #891891 | Open5GS AMF v2.7.7 Denial of Service](https://vuldb.com/submit/891891) (`third-party-advisory`)
- https://github.com/open5gs/open5gs/issues/4397 (`issue-tracking`)
- https://github.com/open5gs/open5gs/commit/abf8a836564b966b5141110fc25ed413c4f17522 (`patch`)
- https://github.com/open5gs/open5gs/releases/tag/v2.8.0 (`patch`)
- https://github.com/open5gs/open5gs/ (`product`)

### Affected packages

- `open5gs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open5gs+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.7@nixos-26.05
  - 2.7.7@nixos-unstable
Affected package maintainers: cc @Bot-wxt1221, @xddxdd

## [CVE-2026-82587](https://nvd.nist.gov/vuln/detail/CVE-2026-82587)

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)

**Open5GS AMF namf-handler.c amf_namf_comm_decode_ue_mm_context_list memory corruption**
A vulnerability was determined in Open5GS up to 2.7.7. This vulnerability affects the function amf_namf_comm_decode_ue_mm_context_list of the file src/amf/namf-handler.c of the component AMF. This manipulation of the argument ueContext.mmContextList[*].allowedNssai causes memory corruption. The attack can be initiated remotely. The exploit has been publicly disclosed and may be utilized. Upgrading to version 2.8.0 is able to resolve this issue. Patch name: abf8a836564b966b5141110fc25ed413c4f17522. It is recommended to upgrade the affected component.

### References

- [VDB-397082 | Open5GS AMF namf-handler.c amf_namf_comm_decode_ue_mm_context_list memory corruption](https://vuldb.com/vuln/397082) (`technical-description`, `vdb-entry`)
- [VDB-397082 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/397082/cti) (`permissions-required`, `signature`)
- [CVE-2026-82587 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-82587) (`third-party-advisory`)
- [Submit #891890 | Open5gs AMF v2.7.7 Denial of Service](https://vuldb.com/submit/891890) (`third-party-advisory`)
- https://github.com/open5gs/open5gs/issues/4398 (`issue-tracking`, `exploit`)
- https://github.com/open5gs/open5gs/commit/abf8a836564b966b5141110fc25ed413c4f17522 (`patch`)
- https://github.com/open5gs/open5gs/releases/tag/v2.8.0 (`patch`)
- https://github.com/open5gs/open5gs/ (`product`)

### Affected packages

- `open5gs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open5gs+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.7@nixos-26.05
  - 2.7.7@nixos-unstable
Affected package maintainers: cc @Bot-wxt1221, @xddxdd

## [CVE-2026-82590](https://nvd.nist.gov/vuln/detail/CVE-2026-82590)

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:X
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): Not Defined (X)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)

**Open5GS SMF nudm-handler.c smf_nudm_sdm_handle_get assertion**
A weakness has been identified in Open5GS up to 2.7.7. The affected element is the function smf_nudm_sdm_handle_get of the file src/smf/nudm-handler.c of the component SMF. Executing a manipulation of the argument preemptCap can lead to reachable assertion. The attack may be launched remotely. Upgrading to version 2.8.0 is sufficient to fix this issue. This patch is called 4554405f29bffd7562abedbee63484825bd90cd5. You should upgrade the affected component.

### References

- [VDB-397085 | Open5GS SMF nudm-handler.c smf_nudm_sdm_handle_get assertion](https://vuldb.com/vuln/397085) (`technical-description`, `vdb-entry`)
- [VDB-397085 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/397085/cti) (`permissions-required`, `signature`)
- [CVE-2026-82590 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-82590) (`third-party-advisory`)
- [Submit #891893 | Open5gs SMF v2.7.7 Denial of Service](https://vuldb.com/submit/891893) (`third-party-advisory`)
- https://github.com/open5gs/open5gs/issues/4455 (`issue-tracking`)
- https://github.com/open5gs/open5gs/commit/4554405f29bffd7562abedbee63484825bd90cd5 (`patch`)
- https://github.com/open5gs/open5gs/releases/tag/v2.8.0 (`patch`)
- https://github.com/open5gs/open5gs/ (`product`)

### Affected packages

- `open5gs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open5gs+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.7@nixos-26.05
  - 2.7.7@nixos-unstable
Affected package maintainers: cc @Bot-wxt1221, @xddxdd

## [CVE-2026-1522](https://nvd.nist.gov/vuln/detail/CVE-2026-1522)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L/E:P/RL:O/RC:C
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Exploit Code Maturity (E): Proof-of-Concept (P)
- Remediation Level (RL): Official Fix (O)
- Report Confidence (RC): Confirmed (C)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Open5GS SGWC s5c-handler.c sgwc_s5c_handle_modify_bearer_response denial of service**
A weakness has been identified in Open5GS up to 2.7.6. This vulnerability affects the function sgwc_s5c_handle_modify_bearer_response of the file src/sgwc/s5c-handler.c of the component SGWC. Executing a manipulation can lead to denial of service. The attack can be launched remotely. The exploit has been made available to the public and could be used for attacks. This patch is called b19cf6a. Applying a patch is advised to resolve this issue. The issue report is flagged as already-fixed.

### References

- [VDB-343193 | Open5GS SGWC s5c-handler.c sgwc_s5c_handle_modify_bearer_response denial of service](https://vuldb.com/?id.343193) (`technical-description`, `vdb-entry`)
- [VDB-343193 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/?ctiid.343193) (`permissions-required`, `signature`)
- [Submit #738371 | Open5GS SGWC v2.7.6 Denial of Service](https://vuldb.com/?submit.738371) (`third-party-advisory`)
- https://github.com/open5gs/open5gs/issues/4266 (`issue-tracking`)
- https://github.com/open5gs/open5gs/issues/4266#event-21968568116 (`issue-tracking`)
- https://github.com/open5gs/open5gs/issues/4266#issue-3794991595 (`issue-tracking`, `exploit`)
- https://github.com/open5gs/open5gs/commit/b19cf6a (`patch`)

### Affected packages

- `open5gs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open5gs+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.6@nixos-unstable
Affected package maintainers: cc @Bot-wxt1221, @xddxdd

## [CVE-2026-1586](https://nvd.nist.gov/vuln/detail/CVE-2026-1586)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L/E:P/RL:O/RC:C
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Exploit Code Maturity (E): Proof-of-Concept (P)
- Remediation Level (RL): Official Fix (O)
- Report Confidence (RC): Confirmed (C)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Open5GS SGWC s11-handler.c ogs_gtp2_f_teid_to_ip denial of service**
A flaw has been found in Open5GS up to 2.7.5. Impacted is the function ogs_gtp2_f_teid_to_ip of the file /sgwc/s11-handler.c of the component SGWC. Executing a manipulation can lead to denial of service. The attack may be performed from remote. The exploit has been published and may be used. It is advisable to implement a patch to correct this issue. The issue report is flagged as already-fixed.

### References

- [VDB-343349 | Open5GS SGWC s11-handler.c ogs_gtp2_f_teid_to_ip denial of service](https://vuldb.com/?id.343349) (`technical-description`, `vdb-entry`)
- [VDB-343349 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/?ctiid.343349) (`permissions-required`, `signature`)
- [Submit #738375 | Open5GS SGWC v2.7.6 Denial of Service](https://vuldb.com/?submit.738375) (`third-party-advisory`)
- https://github.com/open5gs/open5gs/issues/4273 (`issue-tracking`)
- https://github.com/open5gs/open5gs/issues/4273#event-21968643659 (`issue-tracking`)
- https://github.com/open5gs/open5gs/issues/4273#issue-3796030721 (`issue-tracking`, `exploit`)

### Affected packages

- `open5gs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open5gs+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.6@nixos-unstable
Affected package maintainers: cc @Bot-wxt1221, @xddxdd

## [CVE-2026-1738](https://nvd.nist.gov/vuln/detail/CVE-2026-1738)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L/E:P/RL:O/RC:C
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Exploit Code Maturity (E): Proof-of-Concept (P)
- Remediation Level (RL): Official Fix (O)
- Report Confidence (RC): Confirmed (C)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Open5GS SGWC context.c sgwc_tunnel_add assertion**
A flaw has been found in Open5GS up to 2.7.6. The impacted element is the function sgwc_tunnel_add of the file /src/sgwc/context.c of the component SGWC. Executing a manipulation of the argument pdr can lead to reachable assertion. The attack can be executed remotely. The exploit has been published and may be used. It is advisable to implement a patch to correct this issue. The issue report is flagged as already-fixed.

### References

- [VDB-343637 | Open5GS SGWC context.c sgwc_tunnel_add assertion](https://vuldb.com/?id.343637) (`technical-description`, `vdb-entry`)
- [VDB-343637 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/?ctiid.343637) (`permissions-required`, `signature`)
- [Submit #741193 | Open5gs SGWC v2.7.6 Denial of Service](https://vuldb.com/?submit.741193) (`third-party-advisory`)
- https://github.com/open5gs/open5gs/issues/4261 (`issue-tracking`)
- https://github.com/open5gs/open5gs/issues/4261#event-21968563677 (`issue-tracking`)
- https://github.com/open5gs/open5gs/issues/4261#issue-3787803578 (`issue-tracking`, `exploit`)
- https://github.com/open5gs/open5gs/ (`product`)

### Affected packages

- `open5gs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open5gs+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.6@nixos-unstable
Affected package maintainers: cc @xddxdd, @Bot-wxt1221

## [CVE-2026-4240](https://nvd.nist.gov/vuln/detail/CVE-2026-4240)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L/E:P/RL:O/RC:C
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Exploit Code Maturity (E): Proof-of-Concept (P)
- Remediation Level (RL): Official Fix (O)
- Report Confidence (RC): Confirmed (C)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Open5GS CCA smf_s6b_sta_cb denial of service**
A vulnerability was determined in Open5GS up to 2.7.6. The affected element is the function smf_gx_cca_cb/smf_gy_cca_cb/smf_s6b_aaa_cb/smf_s6b_sta_cb of the component CCA Handler. This manipulation causes denial of service. The attack can be initiated remotely. The exploit has been publicly disclosed and may be utilized. Upgrading to version 2.7.7 is sufficient to fix this issue. Patch name: 80eb484a6ab32968e755e628b70d1a9c64f012ec. Upgrading the affected component is recommended.

### References

- [VDB-351182 | Open5GS CCA smf_s6b_sta_cb denial of service](https://vuldb.com/?id.351182) (`technical-description`, `vdb-entry`)
- [VDB-351182 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/?ctiid.351182) (`permissions-required`, `signature`)
- [Submit #771361 | Open5GS MME v2.7.6 Improper Authentication](https://vuldb.com/?submit.771361) (`third-party-advisory`)
- https://github.com/open5gs/open5gs/issues/4343 (`issue-tracking`)
- https://github.com/open5gs/open5gs/issues/4343#issue-4021871895 (`issue-tracking`, `exploit`)
- https://github.com/open5gs/open5gs/commit/80eb484a6ab32968e755e628b70d1a9c64f012ec (`patch`)
- https://github.com/open5gs/open5gs/releases/tag/v2.7.7 (`patch`)
- https://github.com/open5gs/open5gs/ (`product`)

### Affected packages

- `open5gs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open5gs+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @xddxdd, @Bot-wxt1221

## [CVE-2025-15685](https://nvd.nist.gov/vuln/detail/CVE-2025-15685)

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:X
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): Not Defined (X)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)

**Open5GS freeDiameter memory corruption**
A flaw has been found in Open5GS up to 2.7.1. Affected by this vulnerability is an unknown functionality of the component freeDiameter. This manipulation causes memory corruption. The attack is possible to be carried out remotely.

### References

- [VDB-387278 | Open5GS freeDiameter memory corruption](https://vuldb.com/vuln/387278) (`vdb-entry`)
- [VDB-387278 | CTI Indicators (IOB, IOC)](https://vuldb.com/vuln/387278/cti) (`signature`, `permissions-required`)
- [CVE-2025-15685 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2025-15685) (`third-party-advisory`)
- [Submit #867103 | Open5GS v2.7.1 Memory Corruption](https://vuldb.com/submit/867103) (`third-party-advisory`)
- https://github.com/open5gs/open5gs/issues/4156 (`exploit`, `issue-tracking`)
- https://github.com/open5gs/open5gs/ (`product`)

### Affected packages

- `open5gs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open5gs+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.7@nixos-26.05
  - 2.7.7@nixos-unstable
Affected package maintainers: cc @xddxdd, @Bot-wxt1221

## [CVE-2025-15687](https://nvd.nist.gov/vuln/detail/CVE-2025-15687)

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)

**Open5GS SMF Diameter Gx Credit-Control-Answer smf_gx_cca_cb denial of service**
A security flaw has been discovered in Open5GS up to 2.7.6. Impacted is the function smf_gx_cca_cb of the component SMF Diameter Gx Credit-Control-Answer Handler. The manipulation results in denial of service. The attack can be launched remotely. The exploit has been released to the public and may be used for attacks. Upgrading to version 2.7.7 is recommended to address this issue. The patch is identified as f23d7a5e959acd8f37b925dc29b85f26b7d391cb. Upgrading the affected component is advised.

### References

- [VDB-387283 | Open5GS SMF Diameter Gx Credit-Control-Answer smf_gx_cca_cb denial of service](https://vuldb.com/vuln/387283) (`technical-description`, `vdb-entry`)
- [VDB-387283 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/387283/cti) (`signature`, `permissions-required`)
- [CVE-2025-15687 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2025-15687) (`third-party-advisory`)
- [Submit #867119 | Open5GS v2.7.5 Denial of Service](https://vuldb.com/submit/867119) (`third-party-advisory`)
- https://github.com/open5gs/open5gs/issues/4027 (`issue-tracking`)
- https://github.com/open5gs/open5gs/pull/4034 (`patch`, `issue-tracking`)
- https://github.com/user-attachments/files/21515527/SMF.crashes.zip (`exploit`)
- https://github.com/open5gs/open5gs/commit/f23d7a5e959acd8f37b925dc29b85f26b7d391cb (`patch`)
- https://github.com/open5gs/open5gs/releases/tag/v2.7.7 (`patch`)
- https://github.com/open5gs/open5gs/ (`product`)

### Affected packages

- `open5gs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open5gs+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.7@nixos-26.05
  - 2.7.7@nixos-unstable
Affected package maintainers: cc @xddxdd, @Bot-wxt1221

## [CVE-2026-78186](https://nvd.nist.gov/vuln/detail/CVE-2026-78186)

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)

**Open5GS HSS hss-cx-path.c assertion**
A flaw has been found in Open5GS up to 2.8.0. This affects an unknown function of the file src/hss/hss-cx-path.c of the component HSS. This manipulation of the argument User-Name causes reachable assertion. The attack is possible to be carried out remotely. The exploit has been published and may be used. Patch name: c9abe09421eb99bbf1cd7862a3d375e58a4eb9e4. It is recommended to apply a patch to fix this issue.

### References

- [VDB-394568 | Open5GS HSS hss-cx-path.c assertion](https://vuldb.com/vuln/394568) (`vdb-entry`, `technical-description`)
- [VDB-394568 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/394568/cti) (`signature`, `permissions-required`)
- [CVE-2026-78186 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-78186) (`third-party-advisory`)
- [Submit #885203 | open5gs Open5GS 2.8.0 and earlier Reachable Assertion](https://vuldb.com/submit/885203) (`third-party-advisory`)
- https://github.com/open5gs/open5gs/issues/4675 (`exploit`, `issue-tracking`)
- https://github.com/open5gs/open5gs/commit/c9abe09421eb99bbf1cd7862a3d375e58a4eb9e4 (`patch`)
- https://github.com/open5gs/open5gs/ (`product`)

### Affected packages

- `open5gs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open5gs+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.7@nixos-26.05
  - 2.7.7@nixos-unstable
Affected package maintainers: cc @xddxdd, @Bot-wxt1221

## [CVE-2026-78157](https://nvd.nist.gov/vuln/detail/CVE-2026-78157)

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:L/SC:L/SI:L/SA:L/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): Low (L)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
- Modified Subsequent System Impact Availability (MSA): Low (L)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)

**Open5GS Rx AA-Request pcrf-rx-path.c pcrf_rx_aar_cb out-of-bounds**
A vulnerability was detected in Open5GS 2.8.0. This affects the function pcrf_rx_aar_cb of the file src/pcrf/pcrf-rx-path.c of the component Rx AA-Request Handler. Performing a manipulation results in out-of-bounds read. It is possible to initiate the attack remotely. The patch is named c18dc6938bf63cc7374315d3dca303d92066e746. To fix this issue, it is recommended to deploy a patch.

### References

- [VDB-394540 | Open5GS Rx AA-Request pcrf-rx-path.c pcrf_rx_aar_cb out-of-bounds](https://vuldb.com/vuln/394540) (`vdb-entry`, `technical-description`)
- [VDB-394540 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/394540/cti) (`signature`, `permissions-required`)
- [CVE-2026-78157 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-78157) (`third-party-advisory`)
- [Submit #882953 | Open5GS 2.8.0 Out-of-Bounds Read](https://vuldb.com/submit/882953) (`third-party-advisory`)
- https://github.com/open5gs/open5gs/issues/4663 (`exploit`, `issue-tracking`)
- https://github.com/open5gs/open5gs/commit/c18dc6938bf63cc7374315d3dca303d92066e746 (`patch`)
- https://github.com/open5gs/open5gs/ (`product`)

### Affected packages

- `open5gs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open5gs+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.7@nixos-26.05
  - 2.7.7@nixos-unstable
Affected package maintainers: cc @xddxdd, @Bot-wxt1221

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/558443
