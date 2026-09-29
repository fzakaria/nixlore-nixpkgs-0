From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Authlib_library_contains_a_signature=E2=80=91verification_bypas?= =?utf-8?q?s_vulnerability?=
Date: Tue, 29 Sep 2026 06:16:36 +0000
Message-ID: <568134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568134
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2803)

## [CVE-2026-96760](https://nvd.nist.gov/vuln/detail/CVE-2026-96760)

**Authlib library contains a signature‑verification bypass vulnerability**
Authlib (v1.7.2 and below) contains a signature verification bypass vulnerability. The JsonWebSignature.deserialize_json() method accepts a JSON Serialization JWS object and returns the payload as successfully verified without checking for a signature and without requiring a cryptographic key.

### References

- https://github.com/authlib/authlib
- https://kb.cert.org/vuls/id/762428
- https://www.kb.cert.org/vuls/id/762428

### Affected packages

- `python313Packages.authlib` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.authlib+in%3Atitle+-%3E+in%3Atitle))
- `python314Packages.authlib` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.authlib+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @flokli

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568134
