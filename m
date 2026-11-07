From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gst_all_1.gst-plugins-good: security issues < 1.28.6
Date: Sat, 07 Nov 2026 12:03:19 +0000
Message-ID: <584449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584449
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3405)

## [CVE-2026-73472](https://tracker.security.nixos.org/suggestions/by-id/67513) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-73472))

**6.1 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Gstreamer1-plugins-good: gstreamer: integer overflow in avidemux superindex/subindex parsing leading to out-of-bounds read**
A flaw was found in GStreamer gst-plugins-good (avidemux). In the superindex and subindex parsers, integer overflow can bypass bounds checks and cause out-of-bounds reads. Because avidemux is auto-plugged by playbin, decodebin, and gst-discoverer, opening or previewing a crafted AVI is sufficient to trigger the issue. Fixed upstream in gst-plugins-good 1.28.6 (GStreamer-SA-2026-0072).

### References

- https://access.redhat.com/security/cve/CVE-2026-73472 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2514914](https://bugzilla.redhat.com/show_bug.cgi?id=2514914) (`x_refsource_REDHAT`, `issue-tracking`)
- https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/12231
- https://gstreamer.freedesktop.org/security/sa-2026-0072.html

### Additional comment
```
Needs something for stable
```
## [CVE-2026-73473](https://tracker.security.nixos.org/suggestions/by-id/67613) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-73473))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Gstreamer1-plugins-good: gstreamer: missing subindex entry count validation in avidemux leading to denial of service**
A flaw was found in GStreamer gst-plugins-good (avidemux). In the subindex parser, missing validation of the entry count can cause excessive memory allocation and denial of service. Because avidemux is auto-plugged by playbin, decodebin, and gst-discoverer, opening or previewing a crafted AVI is sufficient to trigger the issue. Fixed upstream in gst-plugins-good 1.28.6 (GStreamer-SA-2026-0072).

### References

- https://access.redhat.com/security/cve/CVE-2026-73473 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2514915](https://bugzilla.redhat.com/show_bug.cgi?id=2514915) (`x_refsource_REDHAT`, `issue-tracking`)
- https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/12231
- https://gstreamer.freedesktop.org/security/sa-2026-0072.html

### Additional comment
```
Needs something for stable
```
## [CVE-2026-73471](https://tracker.security.nixos.org/suggestions/by-id/67614) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-73471))

**6.1 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Gstreamer1-plugins-good: gstreamer: out-of-bounds read in avidemux nikon metadata tag parsing**
A flaw was found in GStreamer gst-plugins-good (avidemux). In the Nikon metadata tag parser, a pointer can be dereferenced without verifying that data remains in the buffer, causing out-of-bounds reads. Because avidemux is auto-plugged by playbin, decodebin, and gst-discoverer, opening or previewing a crafted AVI is sufficient to trigger the issue. Fixed upstream in gst-plugins-good 1.28.6 (GStreamer-SA-2026-0072).

### References

- https://access.redhat.com/security/cve/CVE-2026-73471 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2514821](https://bugzilla.redhat.com/show_bug.cgi?id=2514821) (`x_refsource_REDHAT`, `issue-tracking`)
- https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/12231
- https://gstreamer.freedesktop.org/security/sa-2026-0072.html

### Additional comment
```
Needs a backport
```
## Affected packages

- `gst_all_1.gst-plugins-good` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gst_all_1.gst-plugins-good+in%3Atitle))
  - 1.28.7@master
  - 1.26.11@release-26.05

## Affected package maintainers

@hesiod

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584449
