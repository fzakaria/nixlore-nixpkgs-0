From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Juju API Server Denial of Service and Authentication Replay via Unsynchronized Token Map
Date: Sat, 11 Apr 2026 08:52:45 +0000
Message-ID: <508904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508904
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5774](https://nvd.nist.gov/vuln/detail/CVE-2026-5774)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1074)
- affected package maintainers: cc @RealityAnomaly

## Description

Improper synchronization of the userTokens map in the API server in Canonical Juju 4.0.5, 3.6.20, and 2.9.56 may allow an authenticated user to possibly cause a denial of service on the server or possibly reuse a single-use discharge token.

## References

- https://github.com/juju/juju/pull/22206 (`issue-tracking`, `patch`)
- https://github.com/juju/juju/pull/22205 (`issue-tracking`, `patch`)
- https://github.com/juju/juju/security/advisories/GHSA-7m55-2hr4-pw78 (`exploit`)

Affected packages
- `juju` (3.6.11@nixos-25.11, 3.6.12@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508904
