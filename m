From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Aider through 0.86.2 Command Execution via Repository .aider.conf.yml Settings
Date: Mon, 26 Oct 2026 08:27:17 +0000
Message-ID: <579125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579125
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3178)

## [CVE-2026-115726](https://tracker.security.nixos.org/suggestions/by-id/60547) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115726))

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Aider through 0.86.2 Command Execution via Repository .aider.conf.yml Settings**
Aider through 0.86.2 contains a command execution vulnerability that allows attackers to run shell commands by committing a malicious .aider.conf.yml that is auto-loaded without a trust prompt. Attackers can set notifications-command or editor values that are executed via subprocess with shell=True after model replies or /editor use, running commands with the victim's privileges.

### References

- https://github.com/Aider-AI/aider/issues/5885 (`issue-tracking`)
- https://github.com/Aider-AI/aider/blob/v0.86.2/aider/io.py#L1088-L1094 (`technical-description`)
- https://github.com/Aider-AI/aider/blob/v0.86.2/aider/editor.py#L89-L134 (`technical-description`)
- https://github.com/Aider-AI/aider/blob/v0.86.2/aider/main.py#L464-L479 (`technical-description`)
- [VulnCheck Advisory: Aider through 0.86.2 Command Execution via Repository .aider.conf.yml Settings](https://www.vulncheck.com/advisories/aider-through-0.86.2-command-execution-via-repository-aider-conf-yml-settings) (`third-party-advisory`)

## Affected packages

- `aider-chat` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+aider-chat+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@release-26.05
- `aider-chat-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+aider-chat-full+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@release-26.05
- `pkgsRocm.aider-chat` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.aider-chat+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@release-26.05
- `aider-chat-with-help` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+aider-chat-with-help+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@release-26.05
- `aider-chat-with-bedrock` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+aider-chat-with-bedrock+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@release-26.05
- `aider-chat-with-browser` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+aider-chat-with-browser+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@release-26.05
- `pkgsRocm.aider-chat-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.aider-chat-full+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@release-26.05
- `aider-chat-with-playwright` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+aider-chat-with-playwright+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@release-26.05
- `pkgsRocm.aider-chat-with-help` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.aider-chat-with-help+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@release-26.05
- `pkgsRocm.vimPlugins.aider-nvim` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vimPlugins.aider-nvim+in%3Atitle+-%3E+in%3Atitle))
  - 0.7.0@release-26.05
- `pkgsRocm.aider-chat-with-bedrock` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.aider-chat-with-bedrock+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@release-26.05
- `pkgsRocm.aider-chat-with-browser` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.aider-chat-with-browser+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@release-26.05
- `pkgsRocm.aider-chat-with-playwright` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.aider-chat-with-playwright+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/579125
