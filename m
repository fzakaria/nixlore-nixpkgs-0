From: "ribose-jeffreylau" <ribose-jeffreylau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rnp: CVE-2025-13470 + CVE-2025-13402
Date: Fri, 21 Nov 2025 16:33:23 +0000
Message-ID: <463801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463801
X-GitHub-Login: ribose-jeffreylau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


* [CVE-2025-13470](https://www.cve.org/CVERecord?id=CVE-2025-13470)
* [CVE-2025-13402](https://access.redhat.com/security/cve/cve-2025-13402)
* [Vendor Advisory RA-2025-11-20](https://open.ribose.com/advisories/ra-2025-11-20/)

## Description

RNP version 0.18.0 contains a vulnerability in session key generation for
PKESK (Public Key Encrypted Session Key) packets.
Session keys are generated without cryptographically random values.

CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N
* CVSS version: 3.1
* Attack vector (AV): NETWORK
* Attack complexity (AC): LOW
* Privileges required (PR): NONE
* User interaction (UI): NONE
* Scope (S): UNCHANGED
* Confidentiality impact (C): HIGH
* Integrity impact (I): NONE
* Availability impact (A): NONE

Affected packages
* `rnp` (0.18.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463801
