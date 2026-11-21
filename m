From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mapproxy: 8.1.0 -> 8.1.1
Date: Sat, 21 Nov 2026 20:06:50 +0000
Message-ID: <591445.patch.d999e8d576cf@nixpkgs.nixlore.dev>
In-Reply-To: <591445@nixpkgs.nixlore.dev>
References: <591445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591445/commits/d999e8d576cfdfed1a34e4daab2ecf64d905290a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mapproxy/package.nix b/pkgs/by-name/ma/mapproxy/package.nix
index 2ae76e8921fd..94aae55244a9 100644
--- a/pkgs/by-name/ma/mapproxy/package.nix
+++ b/pkgs/by-name/ma/mapproxy/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mapproxy";
-  version = "8.1.0";
+  version = "8.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mapproxy";
     repo = "mapproxy";
     tag = finalAttrs.version;
-    hash = "sha256-fyVkA9e75PRxrxxXHtLstwM/JRNDTOjxquMpG2qmDHc=";
+    hash = "sha256-fd17xwG0we1dyOeNnr3QyZZH2eUG29zTnnlEZwzRIRg=";
   };
 
   prePatch = ''
