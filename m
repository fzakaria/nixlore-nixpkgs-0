From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache Airflow: API extra-links triggers XCom deserialization/class instantiation (Airflow 3.1.5)
Date: Sun, 19 Apr 2026 15:26:48 +0000
Message-ID: <511462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511462
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25917](https://nvd.nist.gov/vuln/detail/CVE-2026-25917)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1193)
- affected package maintainers: cc @taranarmo

## Description

Dag Authors, who normally should not be able to execute code in the webserver context could craft XCom payload causing the webserver to execute arbitrary code. Since Dag Authors are already highly trusted, severity of this issue is Low.

Users are recommended to upgrade to Apache Airflow 3.2.0, which fixes the issue.

## References

- [Apache Airflow PR #61641 (fix)](https://github.com/apache/airflow/pull/61641) (`patch`)
- https://lists.apache.org/thread/6whgpkqbh12rvpfmvcg8b0vwlv4hq3po (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/04/17/9

Affected packages
- `apache-airflow` (2.7.3@nixos-25.11, 3.1.7@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511462
