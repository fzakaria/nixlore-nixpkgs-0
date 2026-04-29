From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?mod=5Fsql_in_ProFTPD_before_1.3.10rc1_allows_remote_attackers_t?= =?utf-8?q?o_execute_=E2=80=A6?=
Date: Wed, 29 Apr 2026 08:38:20 +0000
Message-ID: <514678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514678
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42167](https://nvd.nist.gov/vuln/detail/CVE-2026-42167)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1285)
- affected package maintainers: cc @osnyx, @leona-ya

## Description

mod_sql in ProFTPD before 1.3.10rc1 allows remote attackers to execute arbitrary code via a username, in scenarios where there is logging of USER requests with an expansion such as %U, and the SQL backend allows commands (e.g., COPY TO PROGRAM).

## References

- http://www.proftpd.org/docs/RELEASE_NOTES-1.3.10rc1
- https://github.com/proftpd/proftpd/issues/2052
- https://zeropath.com/blog/proftpd-cve-2026-42167-auth-bypass-privesc-rce
- https://github.com/ZeroPathAI/proftpd-CVE-2026-42167-poc

**8.1 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `proftpd` (1.3.9@nixos-25.11, 1.3.9@nixos-unstable)

## Additional comment
```
Backported in 1.3.9a: https://github.com/proftpd/proftpd/blob/v1.3.9a/NEWS#L53-L54
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514678
