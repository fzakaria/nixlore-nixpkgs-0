From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: moodle: security issues < 5.1.6
Date: Thu, 01 Oct 2026 15:54:06 +0000
Message-ID: <569063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569063
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2854)

## [CVE-2026-102584](https://tracker.security.nixos.org/suggestions/by-id/46626) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102584))

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Moodle: missing capability check allows unauthorised grade penalty recalculation**
A flaw was found in Moodle. Due to a missing capability check, a low-privileged authenticated user can trigger the recalculation of grade penalties without holding the required permissions. This issue allows unauthorized users to modify grade penalty records, potentially altering student assessment scores.

### References

- http://git.moodle.org/gw?p=moodle.git&a=search&h=HEAD&st=commit&s=MDL-88585
- https://access.redhat.com/security/cve/CVE-2026-102584 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2543637](https://bugzilla.redhat.com/show_bug.cgi?id=2543637) (`x_refsource_REDHAT`, `issue-tracking`)
- https://moodle.org/mod/forum/discuss.php?d=482502

## [CVE-2026-102579](https://tracker.security.nixos.org/suggestions/by-id/46647) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102579))

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Moodle: user profile information disclosure via grade web service**
A flaw was found in Moodle. An incorrect capability check in the grade web service allows an authenticated student to access profile information of other students enrolled in the same course that they should not have permission to view. This issue leads to unauthorized information disclosure.

### References

- http://git.moodle.org/gw?p=moodle.git&a=search&h=HEAD&st=commit&s=MDL-89381
- https://access.redhat.com/security/cve/CVE-2026-102579 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2543633](https://bugzilla.redhat.com/show_bug.cgi?id=2543633) (`x_refsource_REDHAT`, `issue-tracking`)
- https://moodle.org/mod/forum/discuss.php?d=482497

## [CVE-2026-102582](https://tracker.security.nixos.org/suggestions/by-id/46692) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102582))

**2.2 LOW** | CVSS:3.1/AV:N/AC:H/PR:H/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Moodle: manual enrolment page accessible when plugin disabled**
A flaw was found in Moodle. The manual enrolment management page did not properly check whether the manual enrolment plugin was disabled, allowing users with enrolment permissions to access the page directly by navigating to its URL. Consequently, an authorized user could manage manual enrolments even after an administrator disabled the feature in the user interface.

### References

- http://git.moodle.org/gw?p=moodle.git&a=search&h=HEAD&st=commit&s=MDL-88593
- https://access.redhat.com/security/cve/CVE-2026-102582 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2543636](https://bugzilla.redhat.com/show_bug.cgi?id=2543636) (`x_refsource_REDHAT`, `issue-tracking`)
- https://moodle.org/mod/forum/discuss.php?d=482500

## [CVE-2026-102578](https://tracker.security.nixos.org/suggestions/by-id/46717) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102578))

**5.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Moodle: sql injection in question bank web service**
A flaw was found in Moodle. An authenticated attacker with access to the question bank web service can submit unsanitized input directly into database queries, resulting in a SQL (Structured Query Language) injection vulnerability. This issue could allow an attacker to view, alter, or delete sensitive data stored in the underlying database.

### References

- http://git.moodle.org/gw?p=moodle.git&a=search&h=HEAD&st=commit&s=MDL-89383
- https://access.redhat.com/security/cve/CVE-2026-102578 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2543632](https://bugzilla.redhat.com/show_bug.cgi?id=2543632) (`x_refsource_REDHAT`, `issue-tracking`)
- https://moodle.org/mod/forum/discuss.php?d=482496

## [CVE-2026-102585](https://tracker.security.nixos.org/suggestions/by-id/46783) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102585))

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Moodle: group validation missing when enrolling user to course**
A flaw was found in Moodle. When enrolling a user into a course while assigning them to a group, the application does not verify whether the selected group actually belongs to that course. An authenticated user with teacher privileges could exploit this flaw to add users to groups within courses they do not have authorization to access.

### References

- http://git.moodle.org/gw?p=moodle.git&a=search&h=HEAD&st=commit&s=MDL-88538
- https://access.redhat.com/security/cve/CVE-2026-102585 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2543639](https://bugzilla.redhat.com/show_bug.cgi?id=2543639) (`x_refsource_REDHAT`, `issue-tracking`)
- https://moodle.org/mod/forum/discuss.php?d=482503

## [CVE-2026-102587](https://tracker.security.nixos.org/suggestions/by-id/46923) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102587))

**2.7 LOW** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Moodle: user list filters bypass profile field visibility**
A flaw was found in Moodle. User list filters do not properly enforce visibility restrictions on user profile fields. An authorized user with manager privileges can filter user lists using profile attributes they are not permitted to view directly, resulting in unauthorized information disclosure by inferring hidden user data.

### References

- http://git.moodle.org/gw?p=moodle.git&a=search&h=HEAD&st=commit&s=MDL-87518
- https://access.redhat.com/security/cve/CVE-2026-102587 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2543642](https://bugzilla.redhat.com/show_bug.cgi?id=2543642) (`x_refsource_REDHAT`, `issue-tracking`)
- https://moodle.org/mod/forum/discuss.php?d=482506

## [CVE-2026-102581](https://tracker.security.nixos.org/suggestions/by-id/46943) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102581))

**4.6 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Moodle: xss in forum post templates due to insufficient escaping**
A flaw was found in Moodle. Insufficient output escaping in templates used to display forum posts enables a stored cross-site scripting (XSS) vulnerability. An attacker can inject malicious content into a forum post, which then executes arbitrary script code in the browser of another user viewing the affected post.

### References

- http://git.moodle.org/gw?p=moodle.git&a=search&h=HEAD&st=commit&s=MDL-88981
- https://moodle.org/mod/forum/discuss.php?d=482499

## [CVE-2026-102583](https://tracker.security.nixos.org/suggestions/by-id/46975) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102583))

**2.7 LOW** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Moodle: incorrect capability check in ai generate image web service**
A flaw was found in Moodle. An incorrect capability check in the artificial intelligence (AI) editor placement's image generation web service allows an authenticated user to invoke the feature without holding the required capability. This flaw permits unauthorized users to access and utilize the AI image generation functionality.

### References

- http://git.moodle.org/gw?p=moodle.git&a=search&h=HEAD&st=commit&s=MDL-88587
- https://access.redhat.com/security/cve/CVE-2026-102583 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2543640](https://bugzilla.redhat.com/show_bug.cgi?id=2543640) (`x_refsource_REDHAT`, `issue-tracking`)
- https://moodle.org/mod/forum/discuss.php?d=482501

## [CVE-2026-102588](https://tracker.security.nixos.org/suggestions/by-id/47064) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102588))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Moodle: csrf in xml grade import**
A flaw was found in Moodle. The XML grade import feature lacks proper Cross-Site Request Forgery (CSRF) token validation. By tricking an authenticated user with grade management permissions into visiting a malicious webpage, an attacker can trigger unauthorized requests on the victim's behalf. This flaw allows a remote attacker to set or overwrite student grades without authorization.

### References

- http://git.moodle.org/gw?p=moodle.git&a=search&h=HEAD&st=commit&s=MDL-84545
- https://access.redhat.com/security/cve/CVE-2026-102588 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2543643](https://bugzilla.redhat.com/show_bug.cgi?id=2543643) (`x_refsource_REDHAT`, `issue-tracking`)
- https://moodle.org/mod/forum/discuss.php?d=482507

## [CVE-2026-102580](https://tracker.security.nixos.org/suggestions/by-id/47129) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102580))

**2.2 LOW** | CVSS:3.1/AV:N/AC:H/PR:H/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Moodle: arbitrary class instantiation via report builder audience classname**
A flaw was found in Moodle. An authenticated attacker can supply an improperly validated audience class name to the Report Builder component, allowing arbitrary class instantiation. This vulnerability enables the unauthorized creation of internal program objects, which may result in unexpected application behavior.

### References

- http://git.moodle.org/gw?p=moodle.git&a=search&h=HEAD&st=commit&s=MDL-89078
- https://access.redhat.com/security/cve/CVE-2026-102580 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2543635](https://bugzilla.redhat.com/show_bug.cgi?id=2543635) (`x_refsource_REDHAT`, `issue-tracking`)
- https://moodle.org/mod/forum/discuss.php?d=482498

## [CVE-2026-102586](https://tracker.security.nixos.org/suggestions/by-id/46956) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102586))

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Moodle: xss via password reset link due to insufficient username escaping**
A flaw was found in Moodle. Insufficient sanitization of username input on the password reset page allows a remote attacker to conduct a cross-site scripting (XSS) attack. By convincing an unauthenticated user to access a specially crafted password reset link, an attacker could execute arbitrary script in the victim's browser.

### References

- http://git.moodle.org/gw?p=moodle.git&a=search&h=HEAD&st=commit&s=MDL-88335
- https://access.redhat.com/security/cve/CVE-2026-102586 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2543641](https://bugzilla.redhat.com/show_bug.cgi?id=2543641) (`x_refsource_REDHAT`, `issue-tracking`)
- https://moodle.org/mod/forum/discuss.php?d=482504

## [CVE-2026-102577](https://tracker.security.nixos.org/suggestions/by-id/46961) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102577))

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Moodle: ssrf risk in url downloader via ipv4-mapped ipv6 address bypass**
A flaw was found in Moodle. Incorrect handling of IPv4-mapped IPv6 addresses within the URL downloader's host-blocking logic allows an authenticated remote user to bypass blocked-host restrictions. By supplying a crafted URL, an attacker can induce the server to make requests to restricted destinations, leading to Server-Side Request Forgery (SSRF).

### References

- http://git.moodle.org/gw?p=moodle.git&a=search&h=HEAD&st=commit&s=MDL-88779
- https://access.redhat.com/security/cve/CVE-2026-102577 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2543604](https://bugzilla.redhat.com/show_bug.cgi?id=2543604) (`x_refsource_REDHAT`, `issue-tracking`)
- https://moodle.org/mod/forum/discuss.php?d=482495

## Affected packages

- `moodle` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+moodle+in%3Atitle+-%3E+in%3Atitle))

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569063
