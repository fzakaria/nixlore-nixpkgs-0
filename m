From: "asmundo" <asmundo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] dotnet: October 2026 SDK channel updates (8.0, 9.0, 10.0, 11.0)
Date: Thu, 15 Oct 2026 07:55:00 +0000
Message-ID: <574338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574338
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- dotnetCorePackages.sdk_8_0: 8.0.425 -> 8.0.426
- dotnetCorePackages.sdk_9_0: 9.0.318 -> 9.0.319
- dotnetCorePackages.sdk_10_0: 10.0.401 -> 10.0.402 (VMR-bootstrap 10.0.112 -> 10.0.113 and prebuilt binary band bumped together; `combineSdk` requires matching runtime versions between bands)
- dotnetCorePackages.sdk_11_0: 11.0.100-rc.1.26425.128 -> 11.0.100-rc.2.26504.105

4 commits, one per channel, in increasing version order.

## Test plan
- [ ] `nix build .#dotnetCorePackages.sdk_8_0`
- [ ] `nix build .#dotnetCorePackages.sdk_9_0`
- [ ] `nix build .#dotnetCorePackages.sdk_10_0`
- [ ] `nix build .#dotnetCorePackages.sdk_11_0`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574338
base-commit: 0375a8d16d6f749b71ad240b1e129f5baf9882fa
