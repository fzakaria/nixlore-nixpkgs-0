From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Heap-based Buffer Overflow in Wireshark
Date: Thu, 09 Jul 2026 09:18:39 +0000
Message-ID: <539899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539899
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2122)

## [CVE-2026-15173](https://nvd.nist.gov/vuln/detail/CVE-2026-15173)

**4.7 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Heap-based Buffer Overflow in Wireshark**
pcapng file parser crash in Wireshark 4.6.0 to 4.6.6 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-53.html
- https://gitlab.com/wireshark/wireshark/-/work_items/21285

### Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle+-%3E+in%3Atitle))
  - 4.6.6@nixos-26.05
  - 4.6.6@nixos-unstable
Affected package maintainers: cc @bjornfor, @fpletz

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539899
