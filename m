From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Authorization Bypass in MLflow AJAX Endpoint
Date: Wed, 08 Apr 2026 12:19:07 +0000
Message-ID: <507888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507888
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33866](https://nvd.nist.gov/vuln/detail/CVE-2026-33866)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0968)
- affected package maintainers: cc @tbenst

## Description

MLflow is vulnerable to an authorization bypass affecting the AJAX endpoint used to download saved model artifacts. Due to missing access‑control validation, a user without permissions to a given experiment can directly query this endpoint and retrieve model artifacts they are not authorized to access.

This issue affects MLflow version through 3.10.1

## References

- https://github.com/mlflow/mlflow/pull/21708 (`patch`)
- https://cert.pl/en/posts/2026/04/CVE-2026-33865/ (`third-party-advisory`)

Affected packages
- `mlflow-server` (3.3.1@nixos-25.11, 3.8.1@nixos-unstable)
- `pkgsRocm.mlflow-server` (3.3.1@nixos-25.11, 3.8.1@nixos-unstable)
- `python312Packages.mlflow` (3.3.1@nixos-25.11)
- `python313Packages.mlflow` (3.3.1@nixos-25.11, 3.8.1@nixos-unstable)
- `python314Packages.mlflow` (3.8.1@nixos-unstable)
- `pkgsRocm.python3Packages.mlflow` (3.3.1@nixos-25.11, 3.8.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507888
