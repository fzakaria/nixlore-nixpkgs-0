From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libsoup: libsoup: information disclosure via cleartext transmission of cookies during https tunnel establishment
Date: Tue, 31 Mar 2026 11:52:22 +0000
Message-ID: <505297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505297
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5119](https://nvd.nist.gov/vuln/detail/CVE-2026-5119)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0856)
- affected package maintainers: cc @hedning, @7c6f434c, @bobby285271, @jtojnar, @lovek323, @dasj19

## Description

A flaw was found in libsoup. When establishing HTTPS tunnels through a configured HTTP proxy, sensitive session cookies are transmitted in cleartext within the initial HTTP CONNECT request. A network-positioned attacker or a malicious HTTP proxy can intercept these cookies, leading to potential session hijacking or user impersonation.

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:H/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `libsoup_3` (3.6.6@nixos-25.11, 3.6.6@nixos-unstable)
- `libsoup_2_4` (2.74.3@nixos-25.11, 2.74.3@nixos-unstable)

## Additional comment
```
https://gitlab.gnome.org/GNOME/libsoup/-/issues/502
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505297
