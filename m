From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.type-infer: 0.0.25 -> 0.0.26
Date: Tue, 02 Dec 2025 19:04:26 +0000
Message-ID: <467231.patch.edb069a0092d@nixpkgs.nixlore.dev>
In-Reply-To: <467231@nixpkgs.nixlore.dev>
References: <467231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467231/commits/edb069a0092d26bc9c591e8cdfc55ff432ecd5d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/type-infer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/type-infer/default.nix b/pkgs/development/python-modules/type-infer/default.nix
index a59301e884ec..0e92139db297 100644
--- a/pkgs/development/python-modules/type-infer/default.nix
+++ b/pkgs/development/python-modules/type-infer/default.nix
@@ -25,7 +25,7 @@ let
     d.stopwords
   ]);
 
-  version = "0.0.25";
+  version = "0.0.26";
   tag = "v${version}";
 in
 buildPythonPackage {
@@ -37,7 +37,7 @@ buildPythonPackage {
     owner = "mindsdb";
     repo = "type_infer";
     inherit tag;
-    hash = "sha256-WL/2WSy3e2Mg/jNS8afUEnCt10wpXho4uOPAkVdzHWA=";
+    hash = "sha256-6zfe9C/werr2CbF//UuzuvP2fpwOVRy4VIlGE8UgY0o=";
   };
 
   patches = [
