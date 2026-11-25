From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apacheHttpdPackages.mod_perl: security issues < 2.0.14
Date: Wed, 25 Nov 2026 07:43:42 +0000
Message-ID: <592879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592879
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3607)

## [CVE-2026-116032](https://tracker.security.nixos.org/suggestions/by-id/77715) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116032))

**Apache Perl: Stack buffer overflow in Apache2::Module::loaded()**
Stack buffer overflow vulnerability in Apache Perl.

This issue affects Apache Perl: from 1.99_01 through 2.0.13.

Users are recommended to upgrade to version 2.0.14, which fixes the issue.

### References

- https://lists.apache.org/thread.html/nb1hoo3dt96o5nmwr7yjf2f75wb1h9h1 (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/11/23/4

## [CVE-2026-116799](https://tracker.security.nixos.org/suggestions/by-id/77904) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116799))

**Apache Perl: OOB read in $r->write($buf, $len, $offset)**
OOB read vulnerability in Apache Perl.

This issue affects Apache Perl: from 1.99_01 through 2.0.13.

Note: The over-read data can be returned to the client in the response.

Users are recommended to upgrade to version 2.0.14, which fixes the issue.

### References

- https://lists.apache.org/thread.html/pgxx83sc8mjvlhy9vpg0zr99nnnrq07r (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/11/23/7

## [CVE-2026-116005](https://tracker.security.nixos.org/suggestions/by-id/78073) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116005))

**Apache Perl: Fixed-size stack buffer overflow in $r->set_basic_credentials()**
Fixed-size stack buffer overflow vulnerability in Apache Perl.

This issue affects Apache Perl: from 1.99_01 through 2.0.13.

Users are recommended to upgrade to version 2.0.14, which fixes the issue.

### References

- https://lists.apache.org/thread.html/f6vyw4jtddsshwz8t2p766op5w2r85k5 (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/11/23/3

## [CVE-2026-116001](https://tracker.security.nixos.org/suggestions/by-id/78117) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116001))

**Apache Perl: NULL pointer dereference under memory allocation failure conditions**
NULL pointer dereference vulnerability in Apache Perl.

This issue affects Apache Perl: from 1.99_04 through 2.0.13.

Users are recommended to upgrade to version 2.0.14, which fixes the issue.

### References

- https://lists.apache.org/thread.html/v8d5xbsx8xry7vg6y1844vyft6t7r7ls (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/11/23/2

## [CVE-2026-116772](https://tracker.security.nixos.org/suggestions/by-id/77993) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116772))

**Apache Perl: OOB read ($@ read with raw SvPVX() when $@ is an object)**
OOB read vulnerability in Apache Perl.

This issue affects Apache Perl: from 1.99_07 through 2.0.13.

Users are recommended to upgrade to version 2.0.14, which fixes the issue.

### References

- https://lists.apache.org/thread.html/zdtb1bxz75cljdlnnd5x8mbzhsrzcwop (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/11/23/6

## [CVE-2026-116043](https://tracker.security.nixos.org/suggestions/by-id/77925) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116043))

**Apache Perl: NULL-pointer dereference (worker crash) in per-request $/ save**
NULL pointer dereference, Out-of-bounds read vulnerability in Apache Perl.

This issue affects Apache Perl: from 1.99_01 through 2.0.13.

Also fixes an out-of-bounds read in per-request $/ save/restore for which CVE-2026-116021 (now rejected) had previously been assigned.

Users are recommended to upgrade to version 2.0.14, which fixes the issue.

### References

- https://lists.apache.org/thread.html/d2cz5gbgcxbzdcvphqq23xmlrhg1bkjd (`vendor-advisory`)

## Affected packages

- `perlPackages.mod_perl2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.mod_perl2+in%3Atitle))
  - 2.0.13@master
  - 2.0.13@release-26.05
- `perl5Packages.mod_perl2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.mod_perl2+in%3Atitle))
  - 2.0.13@master
  - 2.0.13@release-26.05
- `apacheHttpdPackages.mod_perl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+apacheHttpdPackages.mod_perl+in%3Atitle))
  - 2.0.13@master
  - 2.0.13@release-26.05
- `apacheHttpdPackages_2_4.mod_perl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+apacheHttpdPackages_2_4.mod_perl+in%3Atitle))
  - 2.0.13@master
  - 2.0.13@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/592879
