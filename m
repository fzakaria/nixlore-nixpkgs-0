From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Open 5GS WebUI uses a hard-coded JWT signing key
Date: Wed, 21 Jan 2026 07:46:56 +0000
Message-ID: <482207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482207
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-0622](https://nvd.nist.gov/vuln/detail/CVE-2026-0622)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0070)
- affected package maintainers: cc @Bot-wxt1221, @xddxdd

## Description

Open 5GS WebUI uses a hard-coded JWT signing key (change-me) whenever the environment variable JWT_SECRET_KEY is unset

Affected packages
- `open5gs` (2.7.2@nixos-25.05, 2.7.6@nixos-unstable)

## Additional comment
```
Unmerged upstream PR: https://github.com/open5gs/open5gs/pull/857
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482207
