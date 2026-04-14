From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?LibreNMS_versions_before_26.3.0_are_affected_by_an_authenticate?= =?utf-8?q?d_Cross-site_=E2=80=A6?=
Date: Tue, 14 Apr 2026 11:23:22 +0000
Message-ID: <509901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509901
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-2728](https://nvd.nist.gov/vuln/detail/CVE-2026-2728)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1080)
- affected package maintainers: cc @yuyuyureka, @n0emis, @johannwagner, @NetaliDev

## Description

LibreNMS versions before 26.3.0 are affected by an authenticated Cross-site Scripting vulnerability on the showconfig page. Successful exploitation requires administrative privileges. Exploitation could result in XSS attacks being performed against other users with access to the page.

## References

- https://projectblack.io/blog/librenms-authenticated-rce-and-xss/#xss-on-showconfig-page-2630 (`exploit`)

Affected packages
- `librenms` (25.10.0@nixos-25.11, 26.2.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509901
