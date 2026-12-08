From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: traccar: security issues < 6.18.0
Date: Tue, 08 Dec 2026 15:59:42 +0000
Message-ID: <599423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599423
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3897)

## [CVE-2026-144619](https://tracker.security.nixos.org/suggestions/by-id/85760) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144619))

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**Traccar 5.9 before 6.18.0 XML Injection via HttpSmsClient Phone Field**
Traccar 5.9 before 6.18.0 contains an XML injection vulnerability in HttpSmsClient.prepareValue that allows authenticated non-administrator users to inject XML into HTTP SMS gateway requests via their phone field. Attackers can trigger POST /api/notifications/test/sms to add recipients or override sender IDs, sending messages billed to the operator's gateway credentials.

### References

- [Traccar v6.18.0 Release Notes](https://github.com/traccar/traccar/releases/tag/v6.18.0) (`release-notes`)
- https://github.com/traccar/traccar/commit/a0e05945f703984e8a7ef7a14b1a9d18389f3feb (`patch`)
- https://github.com/traccar/traccar/blob/v6.17.0/src/main/java/org/traccar/sms/HttpSmsClient.java#L70-L84 (`technical-description`)
- [VulnCheck Advisory: Traccar 5.9 before 6.18.0 XML Injection via HttpSmsClient Phone Field](https://www.vulncheck.com/advisories/traccar-5.9-before-6.18.0-xml-injection-via-httpsmsclient-phone-field) (`third-party-advisory`)
- https://github.com/traccar/traccar/blob/v6.17.0/src/main/java/org/traccar/api/resource/NotificationResource.java#L102-L110 (`technical-description`)

## [CVE-2026-144617](https://tracker.security.nixos.org/suggestions/by-id/85761) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144617))

**8.2 HIGH** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**Traccar 6.13.0 before 6.18.0 Heap Exhaustion DoS via JT1078 VideoStreamManager**
Traccar 6.13.0 before 6.18.0 contains a denial of service vulnerability that allows remote attackers knowing a registered device identifier to exhaust heap memory through unbounded JT/T 1078 video stream buffers. Attackers can send non-key frames or same-timestamp keyframes across multiple channels and disconnect, leaving retained buffers that crash the server and halt position ingestion.

### References

- [Traccar v6.18.0 Release Notes](https://github.com/traccar/traccar/releases/tag/v6.18.0) (`release-notes`)
- https://github.com/traccar/traccar/commit/c04806d424d93aaa559c25aec810010ce093bda8 (`patch`)
- https://github.com/traccar/traccar/blob/v6.17.0/src/main/java/org/traccar/media/VideoStreamManager.java#L72-L89 (`technical-description`)
- [VulnCheck Advisory: Traccar 6.13.0 before 6.18.0 Heap Exhaustion DoS via JT1078 VideoStreamManager](https://www.vulncheck.com/advisories/traccar-6.13.0-before-6.18.0-heap-exhaustion-dos-via-jt1078-videostreammanager) (`third-party-advisory`)
- https://github.com/traccar/traccar/blob/v6.17.0/src/main/java/org/traccar/protocol/Jt1078ProtocolDecoder.java#L129-L139 (`technical-description`)

## Affected packages

- `traccar` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+traccar+in%3Atitle))
  - 6.18.0@master
  - 6.17.0@release-26.05
  - 6.18.0@release-26.11

## Affected package maintainers

@ungeskriptet, @frederictobiasc

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599423
