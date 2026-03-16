From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Arbitrary File Write via Path Traversal in Google clasp leading to RCE
Date: Mon, 16 Mar 2026 10:07:56 +0000
Message-ID: <500363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500363
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-4092](https://nvd.nist.gov/vuln/detail/CVE-2026-4092)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0671)
- affected package maintainers: cc @natsukium

## Description

Path Traversal in Clasp impacting versions < 3.2.0 allows a remote attacker to perform remote code execution via a malicious Google Apps Script project containing specially crafted filenames with directory traversal sequences.

Affected packages
- `google-clasp` (2.5.0@nixos-25.11, 3.2.0@nixos-unstable)

## Additional comment
```
Upstream patch: https://github.com/google/clasp/commit/ba6bd666fe74de54950122b5d92ecf1dcc02a9d3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500363
