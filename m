From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.csvw: 3.7.0 -> 4.2.0
Date: Fri, 08 May 2026 12:17:33 +0000
Message-ID: <518041.patch.dd1287ffcfea@nixpkgs.nixlore.dev>
In-Reply-To: <518041@nixpkgs.nixlore.dev>
References: <518041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518041/commits/dd1287ffcfea8d0d1c681fb61a3c84c1657a35da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/csvw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/csvw/default.nix b/pkgs/development/python-modules/csvw/default.nix
index 7c768d3b08e7..ec901172ea0a 100644
--- a/pkgs/development/python-modules/csvw/default.nix
+++ b/pkgs/development/python-modules/csvw/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "csvw";
-  version = "3.7.0";
+  version = "4.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cldf";
     repo = "csvw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HftvI4xJy/MX0WTIFNyZqNqIJIlHsWhhURpeQ1XqrT0=";
+    hash = "sha256-+HHYzKfSgcGL1rg4/mHq45nG1RmUK8ikzjOvKKhH6oQ=";
   };
 
   postPatch = ''
