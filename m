From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trackers: 2.4.0 -> 2.5.0
Date: Thu, 02 Jul 2026 04:55:35 +0000
Message-ID: <537668.patch.efd387b84ab5@nixpkgs.nixlore.dev>
In-Reply-To: <537668@nixpkgs.nixlore.dev>
References: <537668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537668/commits/efd387b84ab588f6cdb4948840802d0477e75b88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trackers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trackers/default.nix b/pkgs/development/python-modules/trackers/default.nix
index 62baf9fe8dae..8baaacca4d9e 100644
--- a/pkgs/development/python-modules/trackers/default.nix
+++ b/pkgs/development/python-modules/trackers/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "trackers";
-  version = "2.4.0";
+  version = "2.5.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -25,7 +25,7 @@ buildPythonPackage (finalAttrs: {
     owner = "roboflow";
     repo = "trackers";
     tag = finalAttrs.version;
-    hash = "sha256-BJsRRKz+NyjldT88ZVTkqd0pVul/rLicFA9QpUSOGDg=";
+    hash = "sha256-DSyBzI+hz0o7d8SfpGav5Ezhs3RtjR3pxElOZyCDQwY=";
   };
 
   build-system = [
