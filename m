From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Webkit: webkitgtk / wpe webkit: out-of-bounds read and integer underflow vulnerability leading to dos
Date: Thu, 18 Dec 2025 10:01:40 +0000
Message-ID: <471945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471945
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-13502](https://nvd.nist.gov/vuln/detail/CVE-2025-13502)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2025-0014)

## Description

A flaw was found in WebKitGTK and WPE WebKit. This vulnerability allows an out-of-bounds read and integer underflow, leading to a UIProcess crash (DoS) via a crafted payload to the GLib remote inspector server.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack vector (AV): NETWORK
- Attack complexity (AC): LOW
- Privileges required (PR): NONE
- User interaction (UI): NONE
- Scope (S): UNCHANGED
- Confidentiality impact (C): NONE
- Integrity impact (I): NONE
- Availability impact (A): HIGH

Affected packages
- `webkitgtk_4_0` (2.48.6+abi=4.0@nixos-25.05, 2.48.6+abi=4.0@nixos-unstable)
- `webkitgtk_4_1` (2.48.6+abi=4.1@nixos-25.05, 2.50.1+abi=4.1@nixos-unstable)
- `webkitgtk_6_0` (2.48.6+abi=6.0@nixos-25.05, 2.50.1+abi=6.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/471945
