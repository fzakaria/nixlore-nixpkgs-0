From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ActualBudget server is Missing Authentication for SimpleFIN and Pluggy AI bank sync endpoints
Date: Fri, 27 Feb 2026 11:42:37 +0000
Message-ID: <494763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494763
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27584](https://nvd.nist.gov/vuln/detail/CVE-2026-27584)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0421)
- affected package maintainers: cc @oddlama, @PatrickDaG

## Description

Actual is a local-first personal finance tool. Prior to version 26.2.1, missing authentication middleware in the ActualBudget server component allows any unauthenticated user to query the SimpleFIN and Pluggy.ai integration endpoints and read sensitive bank account balance and transaction information. This vulnerability allows an unauthenticated attacker to read the bank account balance and transaction history of ActualBudget users. This vulnerability impacts all ActualBudget Server users with the SimpleFIN or Pluggy.ai integrations configured. The ActualBudget Server instance must be reachable over the network. Version 26.2.1 patches the issue.

Affected packages
- `actual-server` (25.11.0@nixos-25.11, 26.2.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/actualbudget/actual/security/advisories/GHSA-m2cq-xjgm-f668
Upstream patch: https://github.com/actualbudget/actual/commit/ea937d100956ca56689ff852d99c28589e2a7d88
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494763
