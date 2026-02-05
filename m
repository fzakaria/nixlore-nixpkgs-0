From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Heap_buffer_overflow_in_libvpx_in_Google_Chrome_prior_to_?= =?utf-8?q?=E2=80=A6?=
Date: Thu, 05 Feb 2026 16:17:51 +0000
Message-ID: <487322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487322
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-1861](https://nvd.nist.gov/vuln/detail/CVE-2026-1861)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0129)
- affected package maintainers: cc @JohnRTitor

## Description

Heap buffer overflow in libvpx in Google Chrome prior to 144.0.7559.132 allowed a remote attacker to potentially exploit heap corruption via a crafted HTML page. (Chromium security severity: High)

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `google-chrome` (142.0.7444.175@nixos-25.05, 144.0.7559.109@nixos-unstable)
- `undetected-chromedriver` (142.0.7444.175@nixos-25.05, 144.0.7559.109@nixos-unstable)

## Additional comment
```
https://chromereleases.googleblog.com/2026/02/stable-channel-update-for-desktop.html
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487322
