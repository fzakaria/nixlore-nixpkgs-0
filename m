From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sl1-to-photon: 0.1.3+ -> 0.1.3
Date: Sun, 31 Aug 2025 11:03:46 +0000
Message-ID: <438862.patch.dfdad9d93793@nixpkgs.nixlore.dev>
In-Reply-To: <438862@nixpkgs.nixlore.dev>
References: <438862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438862/commits/dfdad9d93793e2fb47ead25ad618fa002462e3eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/sl1-to-photon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/sl1-to-photon/package.nix b/pkgs/by-name/sl/sl1-to-photon/package.nix
index f763d9fcb90d..826b994e9b4e 100644
--- a/pkgs/by-name/sl/sl1-to-photon/package.nix
+++ b/pkgs/by-name/sl/sl1-to-photon/package.nix
@@ -4,7 +4,7 @@
   python312Packages,
 }:
 let
-  version = "0.1.3+";
+  version = "0.1.3";
 in
 python312Packages.buildPythonApplication rec {
   pname = "sl1-to-photon";
@@ -14,7 +14,7 @@ python312Packages.buildPythonApplication rec {
     owner = "cab404";
     repo = "SL1toPhoton";
     rev = "7edc6ea99818622f5d49ac7af80ddd4916b8c19f";
-    sha256 = "ssFfjlBMi3FHosDBUA2gs71VUIBkEdPVcV3STNxmOIM=";
+    sha256 = "sha256-ssFfjlBMi3FHosDBUA2gs71VUIBkEdPVcV3STNxmOIM=";
   };
 
   pythonPath = with python312Packages; [
