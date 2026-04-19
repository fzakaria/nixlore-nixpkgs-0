From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache Airflow: Users with asset materialization permisssions could trigger Dags they had no access to
Date: Sun, 19 Apr 2026 15:26:52 +0000
Message-ID: <511464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511464
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32228](https://nvd.nist.gov/vuln/detail/CVE-2026-32228)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1195)
- affected package maintainers: cc @taranarmo

## Description

UI / API User with asset materialize permission could trigger dags they had no access to.
Users are advised to migrate to Airflow version 3.2.0 that fixes the issue.

## References

- https://github.com/apache/airflow/pull/63338 (`patch`)
- https://lists.apache.org/thread/s7c75txgt4qf2rofcn43szfwgcrzy0nj (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/04/17/8

Affected packages
- `apache-airflow` (2.7.3@nixos-25.11, 3.1.7@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511464
