From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?CMS_(Cryptographic_Message_Syntax)_parsing_in_gpgsm_in_GnuPG_th?= =?utf-8?q?rough_=E2=80=A6?=
Date: Wed, 24 Jun 2026 12:58:41 +0000
Message-ID: <534938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534938
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1976)

## [CVE-2026-57062](https://nvd.nist.gov/vuln/detail/CVE-2026-57062)

**2.9 LOW** | CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**CMS (Cryptographic Message Syntax) parsing in gpgsm in GnuPG through …**
CMS (Cryptographic Message Syntax) parsing in gpgsm in GnuPG through 2.5.20 mishandles the CMS format for AES-GCM because aes-ICVlen is supposed to be 12 bytes but 4 bytes is accepted. NOTE: this is related to CVE-2026-34182.

### References

- https://blog.calif.io/p/how-to-format-a-ciphertext

### Affected packages

- `gnupg` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gnupg+in%3Atitle+-%3E+in%3Atitle))
  - 2.4.9@nixos-26.05
  - 2.4.9@nixos-unstable
- `gnupg1` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gnupg1+in%3Atitle+-%3E+in%3Atitle))
  - 2.4.9@nixos-26.05
  - 2.4.9@nixos-unstable
- `gnupg24` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gnupg24+in%3Atitle+-%3E+in%3Atitle))
  - 2.4.9@nixos-26.05
  - 2.4.9@nixos-unstable
- `gnupg1compat` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gnupg1compat+in%3Atitle+-%3E+in%3Atitle))
  - 2.4.9@nixos-26.05
  - 2.4.9@nixos-unstable
- `gnupgMinimal` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gnupgMinimal+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @fpletz, @stigtsp, @infinisil, @pyrox0, @balsoft, @andir

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/534938
