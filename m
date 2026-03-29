From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fleet: 4.81.0 -> 4.82.2
Date: Sun, 29 Mar 2026 20:27:14 +0000
Message-ID: <504798.patch.0b9c9fba23c8@nixpkgs.nixlore.dev>
In-Reply-To: <504798@nixpkgs.nixlore.dev>
References: <504798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504798/commits/0b9c9fba23c833b3437f28d32f23b29cdf87b7e6
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-34389, CVE-2026-29180, CVE-2026-26060,
CVE-2026-34386, CVE-2026-34391, CVE-2026-26061, CVE-2026-34387
and CVE-2026-34388.

Fixes https://github.com/NixOS/nixpkgs/issues/504467
Fixes https://github.com/NixOS/nixpkgs/issues/504468
Fixes https://github.com/NixOS/nixpkgs/issues/504469
Fixes https://github.com/NixOS/nixpkgs/issues/504462
Fixes https://github.com/NixOS/nixpkgs/issues/504463
Fixes https://github.com/NixOS/nixpkgs/issues/504464
Fixes https://github.com/NixOS/nixpkgs/issues/504465
Fixes https://github.com/NixOS/nixpkgs/issues/504466

Changes:
https://github.com/fleetdm/fleet/releases/tag/fleet-v4.82.2
https://github.com/fleetdm/fleet/releases/tag/fleet-v4.82.1
https://github.com/fleetdm/fleet/releases/tag/fleet-v4.82.0
(cherry picked from commit 9558d0908463fdc277d1301172b6602e50d3d2af)
---
 pkgs/by-name/fl/fleet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
index ef7d32f049fd..0c60619c9068 100644
--- a/pkgs/by-name/fl/fleet/package.nix
+++ b/pkgs/by-name/fl/fleet/package.nix
@@ -7,15 +7,15 @@
 
 buildGo126Module (finalAttrs: {
   pname = "fleet";
-  version = "4.81.0";
+  version = "4.82.2";
   src = fetchFromGitHub {
     owner = "fleetdm";
     repo = "fleet";
     tag = "fleet-v${finalAttrs.version}";
-    hash = "sha256-LPbMcaQ3YIfh5qwIBB7BwJFgMPurCJudrOzUPm5+VcM=";
+    hash = "sha256-Cbn7phhaDcpYm3nV8nLb/2QVQl9mhsRfHa6GG59MNcA=";
   };
 
-  vendorHash = "sha256-kudomUa5c0OJA2LgqLQ2Az0mDH/s9go3jHdyeALGgs8=";
+  vendorHash = "sha256-hgo+j2+gE0ArGRRvxC/0jcpv0Bp3hvBRO7Wl+9xl8io=";
 
   subPackages = [
     "cmd/fleet"
