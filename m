From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slobdict: 1.0.0 -> 1.1.0
Date: Tue, 17 Mar 2026 23:21:45 +0000
Message-ID: <500861.patch.8e45c9339c34@nixpkgs.nixlore.dev>
In-Reply-To: <500861@nixpkgs.nixlore.dev>
References: <500861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500861/commits/8e45c9339c34263a5a1507287f36733f8443c424
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slobdict/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slobdict/package.nix b/pkgs/by-name/sl/slobdict/package.nix
index 50aa85b78213..3faf403cbea3 100644
--- a/pkgs/by-name/sl/slobdict/package.nix
+++ b/pkgs/by-name/sl/slobdict/package.nix
@@ -17,7 +17,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "slobdict";
-  version = "1.0.0";
+  version = "1.1.0";
 
   pyproject = false; # built with meson
 
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "MuntashirAkon";
     repo = "SlobDict";
     tag = finalAttrs.version;
-    hash = "sha256-V6EmEpxUMZUN9lHSNs4nZBZI2QNxUUWWODukm01lYxY=";
+    hash = "sha256-U4cESOmlrP5ZQlLEm+qn0JyLdQ+ir21y74Gls4D2S6c=";
   };
 
   nativeBuildInputs = [
