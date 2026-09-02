From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Immich Locked Assets Remain Readable Through Albums and Shared Links
Date: Wed, 02 Sep 2026 20:17:44 +0000
Message-ID: <559273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559273
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2480)

## [CVE-2026-82272](https://nvd.nist.gov/vuln/detail/CVE-2026-82272)

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**Immich Locked Assets Remain Readable Through Albums and Shared Links**
Immich through 3.1.0 fails to properly enforce locked asset visibility when assets are locked through the single-asset endpoint, allowing them to remain accessible through shared albums and links. Attackers can read locked assets and their metadata by accessing existing shared albums or links, bypassing the locked visibility protection.

### References

- [GitHub Issue #29526](https://github.com/immich-app/immich/issues/29526) (`issue-tracking`)
- https://github.com/immich-app/immich (`product`)
- [Vulnerable code: asset.service.ts](https://github.com/immich-app/immich/blob/6b478924b25768dfea304ec3b8273b8316903304/server/src/services/asset.service.ts) (`technical-description`)
- [Vulnerable code: access.repository.ts](https://github.com/immich-app/immich/blob/6b478924b25768dfea304ec3b8273b8316903304/server/src/repositories/access.repository.ts) (`technical-description`)
- [VulnCheck Advisory: Immich Locked Assets Remain Readable Through Albums and Shared Links](https://www.vulncheck.com/advisories/immich-locked-assets-remain-readable-through-albums-and-shared-links) (`third-party-advisory`)

### Affected packages

- `immich` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+immich+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.5@nixos-26.05
  - 2.7.5@nixos-unstable
- `immich-go` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+immich-go+in%3Atitle+-%3E+in%3Atitle))
  - 0.31.0@nixos-26.05
  - 0.32.0@nixos-unstable
- `immich-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+immich-cli+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.5@nixos-26.05
  - 2.7.5@nixos-unstable
- `immichframe` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+immichframe+in%3Atitle+-%3E+in%3Atitle))
- `immich-kiosk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+immich-kiosk+in%3Atitle+-%3E+in%3Atitle))
  - 0.31.0@nixos-26.05
  - 0.31.0@nixos-unstable
- `immich-public-proxy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+immich-public-proxy+in%3Atitle+-%3E+in%3Atitle))
  - 1.15.6@nixos-26.05
  - 2.5.0@nixos-unstable
- `immich-machine-learning` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+immich-machine-learning+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.5@nixos-26.05
  - 2.7.5@nixos-unstable
- `python313Packages.aioimmich` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.aioimmich+in%3Atitle+-%3E+in%3Atitle))
  - 0.14.1@nixos-26.05
  - 0.15.1@nixos-unstable
- `python314Packages.aioimmich` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.aioimmich+in%3Atitle+-%3E+in%3Atitle))
  - 0.14.1@nixos-26.05
  - 0.15.1@nixos-unstable
- `gnomeExtensions.immich-wallpaper` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gnomeExtensions.immich-wallpaper+in%3Atitle+-%3E+in%3Atitle))
  - 11@nixos-26.05
  - 11@nixos-unstable
- `pkgsRocm.immich-machine-learning` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.immich-machine-learning+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.5@nixos-26.05
  - 2.7.5@nixos-unstable
Affected package maintainers: cc @honnip, @Scrumplex, @jvanbruegge, @Titaniumtown, @dotlambda, @kai-tub, @diogotcorreia, @Eschguy, @tlvince, @Jaculabilis, @jfly

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/559273
