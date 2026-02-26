From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MLflow Use of Default Password Authentication Bypass Vulnerability
Date: Thu, 26 Feb 2026 10:30:19 +0000
Message-ID: <494318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494318
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-2635](https://nvd.nist.gov/vuln/detail/CVE-2026-2635)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0314)
- affected package maintainers: cc @tbenst

## Description

MLflow Use of Default Password Authentication Bypass Vulnerability. This vulnerability allows remote attackers to bypass authentication on affected installations of MLflow. Authentication is not required to exploit this vulnerability.

The specific flaw exists within the basic_auth.ini file. The file contains hard-coded default credentials. An attacker can leverage this vulnerability to bypass authentication and execute arbitrary code in the context of the administrator. Was ZDI-CAN-28256.

Affected packages
- `mlflow-server` (3.3.1@nixos-25.11, 3.3.1@nixos-unstable)
- `pkgsRocm.mlflow-server` (3.3.1@nixos-25.11, 3.3.1@nixos-unstable)
- `python312Packages.mlflow` (3.3.1@nixos-25.11)
- `python313Packages.mlflow` (3.3.1@nixos-25.11, 3.3.1@nixos-unstable)
- `python314Packages.mlflow` (3.3.1@nixos-unstable)
- `pkgsRocm.python3Packages.mlflow` (3.3.1@nixos-25.11, 3.3.1@nixos-unstable)

## Additional comment
```
Upstream PR: https://github.com/mlflow/mlflow/pull/19260
ZDI advisory: https://www.zerodayinitiative.com/advisories/ZDI-26-111/
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494318
