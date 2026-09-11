From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Forgejo_before_16.0.4_allows_remote_code_execution_via_a_crafte?= =?utf-8?q?d_=E2=80=A6?=
Date: Fri, 11 Sep 2026 06:14:09 +0000
Message-ID: <562159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562159
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2552)

## [CVE-2026-89094](https://nvd.nist.gov/vuln/detail/CVE-2026-89094)

**9.9 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Forgejo before 16.0.4 allows remote code execution via a crafted …**
Forgejo before 16.0.4 allows remote code execution via a crafted template repository because template expansion on files in .forgejo/template is mishandled.

### References

- https://news.ycombinator.com/item?id=49645907
- https://codeberg.org/forgejo/forgejo/milestone/139655

### Affected packages

- `forgejo` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+forgejo+in%3Atitle+-%3E+in%3Atitle))
  - 15.0.3@nixos-26.05
  - 15.0.3@nixos-unstable
- `forgejo-lts` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+forgejo-lts+in%3Atitle+-%3E+in%3Atitle))
  - 15.0.3@nixos-26.05
  - 15.0.3@nixos-unstable
Affected package maintainers: cc @bendlas, @tebriel, @christoph-heiss, @pyrox0, @NyCodeGHG, @adamcstephens, @emilylange

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562159
