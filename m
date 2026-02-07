From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zulip affected by Stored XSS in user profile modal
Date: Sat, 07 Feb 2026 17:45:52 +0000
Message-ID: <488024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488024
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-24050](https://nvd.nist.gov/vuln/detail/CVE-2026-24050)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0142)
- affected package maintainers: cc @andersk

## Description

Zulip is an open-source team collaboration tool. From 5.0 to before 11.5, some administrative actions on the user profile were susceptible to stored XSS in group names or channel names. Exploiting these vulnerabilities required the user explicitly interacting with the problematic object. This vulnerability is fixed in 11.5.

Affected packages
- `zulip` (5.12.3@nixos-25.11, 5.12.3@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/zulip/zulip/security/advisories/GHSA-56qv-8823-6fq9
Upstream patch: https://github.com/zulip/zulip/commit/e6093d9e4788f4d82236d856c5ed7b16767886a7
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488024
