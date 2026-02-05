From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: n8n Arbitrary File Write leading to RCE in n8n Merge Node
Date: Thu, 05 Feb 2026 15:21:51 +0000
Message-ID: <487287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487287
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25056](https://nvd.nist.gov/vuln/detail/CVE-2026-25056)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0110)

## Description

n8n is an open source workflow automation platform. Prior to versions 1.118.0 and 2.4.0, a vulnerability in the Merge node's SQL Query mode allowed authenticated users with permission to create or modify workflows to write arbitrary files to the n8n server's filesystem potentially leading to remote code execution. This issue has been patched in versions 1.118.0 and 2.4.0.

Affected packages
- `n8n` (1.123.11@nixos-25.11, 2.4.6@nixos-unstable)

## Additional comment
```
Fixed in https://github.com/NixOS/nixpkgs/pull/482177 (unstable), stable was never impacted
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487287
