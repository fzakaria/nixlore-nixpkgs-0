From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Inappropriate_implementation_in_DevTools_in_Google_Chrome_prior?= =?utf-8?q?_to_145.0.7632.116_=E2=80=A6?=
Date: Tue, 24 Feb 2026 22:38:16 +0000
Message-ID: <493823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493823
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-3063](https://nvd.nist.gov/vuln/detail/CVE-2026-3063)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0310)
- affected package maintainers: cc @JohnRTitor

## Description

Inappropriate implementation in DevTools in Google Chrome prior to 145.0.7632.116 allowed an attacker who convinced a user to install a malicious extension to inject scripts or HTML into a privileged page via DevTools. (Chromium security severity: High)

Affected packages
- `google-chrome` (145.0.7632.109@nixos-25.11, 145.0.7632.75@nixos-unstable)

## Additional comment
```
https://chromereleases.googleblog.com/2026/02/stable-channel-update-for-desktop_23.html
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493823
