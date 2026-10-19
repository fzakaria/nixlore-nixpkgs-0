From: "RollingTom" <RollingTom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?ovhcloud-cli:_upstream_supply-chain_compromise_of_v0.11.0?= =?utf-8?q?=E2=80=93v0.15.0,_update_to_0.16.0?=
Date: Mon, 19 Oct 2026 20:03:53 +0000
Message-ID: <576096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576096
X-GitHub-Login: RollingTom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Summary

OVHcloud announced today (2026-10-19) that the official `ovh/ovhcloud-cli` repository was compromised via a developer's GitHub account. Releases **v0.11.0, v0.12.0, v0.13.0, v0.14.0 and v0.15.0** are considered compromised: a binary designed to collect secrets from disk was added. Upstream says v0.10.0 and the new **v0.16.0** (signed tag, immutable release assets) are clean.

### Affected in nixpkgs

- `nixos-26.05`: `ovhcloud-cli` 0.11.0
  https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/ov/ovhcloud-cli/package.nix
- `master`: `ovhcloud-cli` 0.15.0
  https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ov/ovhcloud-cli/package.nix

### References

- Upstream repo: https://github.com/ovh/ovhcloud-cli
- Upstream announcement: https://x.com/olesovhcom/status/2112225308589834260?s=20
- Press coverage (FR): https://www.cyberattaque.org/ovhcloud-un-hacker-piege-plusieurs-versions-de-son-cli-officiel/

### Notify maintainers

@anthonyroussel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576096
