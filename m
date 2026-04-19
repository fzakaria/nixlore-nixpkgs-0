From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache Airflow: Exposing stack trace in case of constraint error
Date: Sun, 19 Apr 2026 15:26:39 +0000
Message-ID: <511459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511459
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-30912](https://nvd.nist.gov/vuln/detail/CVE-2026-30912)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1190)
- affected package maintainers: cc @taranarmo

## Description

In case of SQL errors, exception/stack trace of errors was exposed in API even if "api/expose_stack_traces" was set to false. That could lead to exposing additional information to potential attacker. Users are recommended to upgrade to Apache Airflow 3.2.0, which fixes the issue.

## References

- https://github.com/apache/airflow/pull/63028 (`patch`)
- https://lists.apache.org/thread/tp6kz1hnfb3zsrrtg19myo8x5x80w8r9 (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/04/17/5

Affected packages
- `apache-airflow` (2.7.3@nixos-25.11, 3.1.7@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511459
