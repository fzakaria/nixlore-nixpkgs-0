From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: toeverything AFFiNE Public Markdown Preview Endpoint :docId allowDocPreview authorization
Date: Mon, 04 May 2026 11:11:12 +0000
Message-ID: <516455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516455
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-7702](https://nvd.nist.gov/vuln/detail/CVE-2026-7702)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1370)
- affected package maintainers: cc @xiaoxiangmoe, @redyf, @ri-char

## Description

A vulnerability was detected in toeverything AFFiNE up to 0.26.3. This issue affects the function allowDocPreview of the file /workspace/:workspaceId/:docId of the component Public Markdown Preview Endpoint. The manipulation results in authorization bypass. It is possible to launch the attack remotely. The exploit is now public and may be used. The vendor was contacted early about this disclosure but did not respond in any way.

## References

- [VDB-360871 | toeverything AFFiNE Public Markdown Preview Endpoint :docId allowDocPreview authorization](https://vuldb.com/vuln/360871) (`vdb-entry`, `technical-description`)
- https://github.com/ngocnn97/security-advisories/blob/main/AFFiNE_BAC_PoC.mp4 (`exploit`)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N/E:P/RL:X/RC:R
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Exploit Code Maturity (E): Proof-of-Concept (P)
- Remediation Level (RL): Not Defined (X)
- Report Confidence (RC): Reasonable (R)

Affected packages
- `affine` (0.25.5@nixos-25.11, 0.26.4@nixos-unstable)
- `affine-bin` (0.18.1@nixos-25.11, 0.18.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516455
