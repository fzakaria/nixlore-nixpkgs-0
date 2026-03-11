From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Istio JWKS resolver to prevent private key material from being exposed when JWKS fetch fails.
Date: Wed, 11 Mar 2026 12:23:34 +0000
Message-ID: <498851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498851
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-31837](https://nvd.nist.gov/vuln/detail/CVE-2026-31837)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0617)
- affected package maintainers: cc @bryanasdev000, @ryan4yin, @veehaitch

## Description

Istio is an open platform to connect, manage, and secure microservices. Prior to 1.29.1, 1.28.5, and 1.27.8, a user of Istio is impacted if the JWKS resolver becomes unavailable or the fetch fails, exposing hardcoded defaults regardless of use of the RequestAuthentication resource. This vulnerability is fixed in 1.29.1, 1.28.5, and 1.27.8.

Affected packages
- `istioctl` (1.28.0@nixos-25.11, 1.28.3@nixos-unstable)

## Additional comment
```
https://github.com/istio/istio/security/advisories/GHSA-v75c-crr9-733c
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498851
