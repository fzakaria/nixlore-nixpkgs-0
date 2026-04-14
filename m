From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?LibreNMS_versions_before_26.3.0_are_affected_by_an_authenticate?= =?utf-8?q?d_remote_=E2=80=A6?=
Date: Tue, 14 Apr 2026 11:24:17 +0000
Message-ID: <509914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509914
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-6204](https://nvd.nist.gov/vuln/detail/CVE-2026-6204)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1093)
- affected package maintainers: cc @yuyuyureka, @n0emis, @johannwagner, @NetaliDev

## Description

LibreNMS versions before 26.3.0 are affected by an authenticated remote code execution vulnerability by abusing the Binary Locations config and the Netcommand feature. Successful exploitation requires administrative privileges. Exploitation could result in compromise of the underlying web server.

## References

- https://github.com/librenms/librenms/security/advisories/GHSA-pr3g-phhr-h8fh (`vendor-advisory`)
- https://projectblack.io/blog/librenms-authenticated-rce-and-xss/#binary-path-rce-poc (`exploit`)

Affected packages
- `librenms` (25.10.0@nixos-25.11, 26.2.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509914
