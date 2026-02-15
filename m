From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Arbitrary File Read in Keras via HDF5 External Datasets
Date: Sun, 15 Feb 2026 14:14:37 +0000
Message-ID: <490680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490680
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-1669](https://nvd.nist.gov/vuln/detail/CVE-2026-1669)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0240)
- affected package maintainers: cc @GaetanLepage

## Description

Arbitrary file read in the model loading mechanism (HDF5 integration) in Keras versions 3.0.0 through 3.13.1 on all supported platforms allows a remote attacker to read local files and disclose sensitive information via a crafted .keras model file utilizing HDF5 external dataset references.

Affected packages
- `python312Packages.keras` (3.12.0@nixos-25.11)
- `python313Packages.keras` (3.12.0@nixos-25.11, 3.13.2@nixos-unstable)
- `pkgsRocm.python3Packages.keras` (3.12.0@nixos-25.11, 3.13.2@nixos-unstable)

## Additional comment
```
Upstream issue: https://github.com/keras-team/keras/pull/22057
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490680
