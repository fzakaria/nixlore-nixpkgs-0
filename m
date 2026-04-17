From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache Airflow: JWT token appearing in logs
Date: Fri, 17 Apr 2026 12:17:06 +0000
Message-ID: <510874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510874
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-31987](https://nvd.nist.gov/vuln/detail/CVE-2026-31987)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1143)
- affected package maintainers: cc @taranarmo

## Description

JWT Tokens used by tasks were exposed in logs. This could allow UI users to act as Dag Authors.
Users are advised to upgrade to Airflow version that contains fix.

Users are recommended to upgrade to version 3.2.0, which fixes this issue.

## References

- https://github.com/apache/airflow/pull/62964 (`patch`)
- https://github.com/apache/airflow/issues/62428 (`issue-tracking`)
- https://github.com/apache/airflow/issues/62773 (`issue-tracking`)
- https://lists.apache.org/thread/pvsrtxzwo9xy6xgknmwslv4zrw70kt6g (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/04/16/7

Affected packages
- `apache-airflow` (2.7.3@nixos-25.11, 3.1.7@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510874
