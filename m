From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Giflib_contains_a_double-free_vulnerability_that_is_the_result_?= =?utf-8?q?of_=E2=80=A6?=
Date: Wed, 11 Mar 2026 12:23:38 +0000
Message-ID: <498852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498852
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-23868](https://nvd.nist.gov/vuln/detail/CVE-2026-23868)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0618)

## Description

Giflib contains a double-free vulnerability that is the result of a shallow copy in GifMakeSavedImage and incorrect error handling. The conditions needed to trigger this vulnerability are difficult but may be possible.

Affected packages
- `giflib` (5.2.2@nixos-25.11, 5.2.2@nixos-unstable)

## Additional comment
```
https://www.facebook.com/security/advisories/cve-2026-23868
https://sourceforge.net/p/giflib/code/ci/f5b7267aed3665ef025c13823e454170d031c106/tree/gifalloc.c?diff=5146815377b7395944cb683a08c43eee3f631eb7
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498852
