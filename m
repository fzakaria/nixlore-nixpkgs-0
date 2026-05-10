From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Kdenlive_before_26.04.1_allows_dangerous_proxy_parameters_when_?= =?utf-8?q?an_attacker-controlled_=E2=80=A6?=
Date: Sun, 10 May 2026 16:18:05 +0000
Message-ID: <518762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518762
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-45184](https://nvd.nist.gov/vuln/detail/CVE-2026-45184)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1466)
- affected package maintainers: cc @bkchr, @nyanloutre, @peterhoeg, @NickCao, @ttuegel, @K900, @FRidh, @LunNova, @mjm, @SuperSandro2000, @ilya-fedin

## Description

Kdenlive before 26.04.1 allows dangerous proxy parameters when an attacker-controlled project file is used.

## References

- https://commits.kde.org/kdenlive/94042ddd259551e4a7a5f6672329752972c84685
- https://commits.kde.org/kdenlive/c3999aacc6da54756f3df8aab03b900459562ecd

**6.5 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

Affected packages
- `kdePackages.kdenlive` (25.08.3@nixos-25.11, 26.04.0@nixos-unstable)
- `pkgsRocm.kdePackages.kdenlive` (26.04.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518762
