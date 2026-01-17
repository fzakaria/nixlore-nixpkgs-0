From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deno node:crypto doesn't finalize cipher
Date: Sat, 17 Jan 2026 11:40:01 +0000
Message-ID: <481000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481000
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-22863](https://nvd.nist.gov/vuln/detail/CVE-2026-22863)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0018)
- affected package maintainers: cc @06kellyjac, @ofalvai, @honnip, @dotlambda, @fabaff, @mweinelt, @LeshaInc, @Mic92, @magnetophon, @ratsclub

## Description

Deno is a JavaScript, TypeScript, and WebAssembly runtime. Before 2.6.0, node:crypto doesn't finalize cipher. The vulnerability allows an attacker to have infinite encryptions. This can lead to naive attempts at brute forcing, as well as more refined attacks with the goal to learn the server secrets. This vulnerability is fixed in 2.6.0.

Affected packages
- `deno` (2.2.12@nixos-25.05, 2.5.6@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/denoland/deno/security/advisories/GHSA-5379-f5hf-w38v
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481000
