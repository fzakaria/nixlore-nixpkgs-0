From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CVE-2026-5172
Date: Tue, 12 May 2026 11:42:19 +0000
Message-ID: <519348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519348
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5172](https://nvd.nist.gov/vuln/detail/CVE-2026-5172)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1490)

## Description

A buffer overflow in dnsmasq’s extract_addresses() function allows an attacker to trigger a heap out-of-bounds read and crash by exploiting a malformed DNS response, enabling extract_name() to advance the pointer past the record’s end.

## References

- https://www.kb.cert.org/vuls/id/471747
- https://lists.thekelleys.org.uk/pipermail/dnsmasq-discuss/2026q2/018471.html
- https://github.com/NixOS/nixpkgs/pull/519082
- https://github.com/NixOS/nixpkgs/pull/519093

Affected packages
- `dnsmasq` (2.92@nixos-25.11, 2.92@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519348
