From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] qcal: 0.9.2 -> 0.9.3
Date: Fri, 03 Oct 2025 07:58:15 +0000
Message-ID: <448168.patch.5455638e3e34@nixpkgs.nixlore.dev>
In-Reply-To: <448168@nixpkgs.nixlore.dev>
References: <448168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448168/commits/5455638e3e348c0d797ad46329eeb70f484f9ccd
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qc/qcal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qc/qcal/package.nix b/pkgs/by-name/qc/qcal/package.nix
index 19934ad7a3cd..3dfc62ce4f40 100644
--- a/pkgs/by-name/qc/qcal/package.nix
+++ b/pkgs/by-name/qc/qcal/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule rec {
   pname = "qcal";
-  version = "0.9.2";
+  version = "0.9.3";
   src = fetchFromSourcehut {
     owner = "~psic4t";
     repo = "qcal";
     rev = version;
-    hash = "sha256-azUN4oYbD0fBZav4ogh/mELV9+IW6aAV7Oom8Wq6sYI=";
+    hash = "sha256-VnUbell8/9nnx+FBfXSV+jwQ4SwaX0kzZsp9MeD8uT4=";
   };
-  vendorHash = "sha256-W9g2JzShvm2hJ+fcdwsoD3B6iUU55ufN6FTTl6qK6Oo=";
+  vendorHash = null;
 
   # Replace "config-sample.json" in error message with the absolute path
   # to that config file in the nix store
