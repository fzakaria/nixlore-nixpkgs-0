From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] juju: 4.0.15 -> 4.0.16
Date: Sat, 28 Nov 2026 10:14:59 +0000
Message-ID: <594528.patch.3e73781a9aaf@nixpkgs.nixlore.dev>
In-Reply-To: <594528@nixpkgs.nixlore.dev>
References: <594528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594528/commits/3e73781a9aaf4d90fb0605472325f7080e943ac3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9a516f55f9952619fc78c5ee05aad6967b56c9aa)
---
 pkgs/by-name/ju/juju/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ju/juju/package.nix b/pkgs/by-name/ju/juju/package.nix
index 6da510bb0e07..e3990a3c5c54 100644
--- a/pkgs/by-name/ju/juju/package.nix
+++ b/pkgs/by-name/ju/juju/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "juju";
-  version = "4.0.15";
+  version = "4.0.16";
 
   src = fetchFromGitHub {
     owner = "juju";
     repo = "juju";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-iugWBXxAKgW77dLYZdjKlmwjuaea3yCjWX4Hr3qobVI=";
+    hash = "sha256-JS/hLd6s5L8H78aj+ROZtjHuPysxO8kd/QmrrEPxsls=";
   };
 
-  vendorHash = "sha256-R84DFkXmI5KUhb/0HMuDqE2QYPKguVdTfBNYkroN/oo=";
+  vendorHash = "sha256-PVatDTls9w4K3+ilSGO0JK4Cr6/1497GdJ3nYlIEZvE=";
 
   subPackages = [
     "cmd/juju"
