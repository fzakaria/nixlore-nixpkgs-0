From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?An_open_redirect_vulnerability_exists_in_django-allauth_version?= =?utf-8?q?s_prior_to_=E2=80=A6?=
Date: Sat, 07 Mar 2026 17:16:39 +0000
Message-ID: <497645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497645
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27982](https://nvd.nist.gov/vuln/detail/CVE-2026-27982)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0563)
- affected package maintainers: cc @DerDennisOP

## Description

An open redirect vulnerability exists in django-allauth versions prior to 65.14.1 when SAML IdP initiated SSO is enabled (it is disabled by default), which may allow an attacker to redirect users to an arbitrary external website via a crafted URL.

Affected packages
- `python312Packages.django-allauth` (65.12.0@nixos-25.11)
- `python313Packages.django-allauth` (65.12.0@nixos-25.11, 65.14.3@nixos-unstable)
- `python314Packages.django-allauth` (65.14.3@nixos-unstable)

## Additional comment
```
https://allauth.org/news/2026/02/django-allauth-65.14.1-released/
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497645
