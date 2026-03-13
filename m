From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cap'n Proto has an integer overflow in KJ-HTTP
Date: Fri, 13 Mar 2026 17:52:05 +0000
Message-ID: <499628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499628
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32239](https://nvd.nist.gov/vuln/detail/CVE-2026-32239)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0629)
- affected package maintainers: cc @lf-, @9999years, @RaitoBezarius, @Qyriad, @alois31

## Description

Cap'n Proto is a data interchange format and capability-based RPC system. Prior to 1.4.0, a negative Content-Length value was converted to unsigned, treating it as an impossibly large length instead. In theory, this bug could enable HTTP request/response smuggling. This vulnerability is fixed in 1.4.0.

Affected packages
- `capnproto` (1.2.0@nixos-25.11, 1.2.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/capnproto/capnproto/security/advisories/GHSA-qjx3-pp3m-9jpm
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499628
