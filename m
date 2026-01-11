From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Insecure direct object reference
Date: Sun, 11 Jan 2026 16:17:30 +0000
Message-ID: <479078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479078
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-14881](https://nvd.nist.gov/vuln/detail/CVE-2025-14881)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0008)

## Description

Multiple API endpoints allowed access to sensitive files from other users by knowing the UUID of the file that were not intended to be accessible by UUID only.

Affected packages
- `pretix` (2025.4.0@nixos-25.05, 2025.9.0@nixos-25.11, 2025.9.0@nixos-unstable)

## Additional comment
```
https://github.com/NixOS/nixpkgs/pull/472420 (Unstable)
https://github.com/NixOS/nixpkgs/pull/472424 (25.11)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479078
