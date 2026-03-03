From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PKCS7_verify Signature Validation Bypass in AWS-LC
Date: Tue, 03 Mar 2026 07:43:17 +0000
Message-ID: <496124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496124
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-3338](https://nvd.nist.gov/vuln/detail/CVE-2026-3338)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0501)
- affected package maintainers: cc @theoparis

## Description

Improper signature validation in PKCS7_verify() in AWS-LC allows an unauthenticated user to bypass signature verification when processing PKCS7 objects with Authenticated Attributes.

Customers of AWS services do not need to take action. Applications using AWS-LC should upgrade to AWS-LC version 1.69.0.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:H/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)

Affected packages
- `aws-lc` (1.65.0@nixos-25.11, 1.67.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/aws/aws-lc/security/advisories/GHSA-jchq-39cv-q4wj
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496124
