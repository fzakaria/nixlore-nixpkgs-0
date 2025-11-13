From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duplicity: 3.0.5.1 -> 3.0.6
Date: Thu, 13 Nov 2025 12:27:01 +0000
Message-ID: <461221.patch.760c3343e64c@nixpkgs.nixlore.dev>
In-Reply-To: <461221@nixpkgs.nixlore.dev>
References: <461221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461221/commits/760c3343e64c005d38d9ad81405d5d29858626a7
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/duplicity/package.nix b/pkgs/by-name/du/duplicity/package.nix
index 42907aa7d1a4..97bec3630c34 100644
--- a/pkgs/by-name/du/duplicity/package.nix
+++ b/pkgs/by-name/du/duplicity/package.nix
@@ -22,14 +22,14 @@
 let
   self = python3.pkgs.buildPythonApplication rec {
     pname = "duplicity";
-    version = "3.0.5.1";
+    version = "3.0.6";
     format = "setuptools";
 
     src = fetchFromGitLab {
       owner = "duplicity";
       repo = "duplicity";
       rev = "rel.${version}";
-      hash = "sha256-fL4rvXcLKfEXuy5LKpFjFu+P3be7/T342+BgeO/dfp8=";
+      hash = "sha256-aLYpB09FHocguh//2vd1MFYYhpJelgT9vW9qoOnpR+Q=";
     };
 
     patches = [
