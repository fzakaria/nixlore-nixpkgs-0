From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yocto-cooker: 1.5.0 -> 1.6.0
Date: Fri, 09 Oct 2026 07:36:54 +0000
Message-ID: <572036.patch.52d1490a6b01@nixpkgs.nixlore.dev>
In-Reply-To: <572036@nixpkgs.nixlore.dev>
References: <572036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572036/commits/52d1490a6b017b95ad8fede664f7165cb20cbe92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yocto-cooker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yo/yocto-cooker/package.nix b/pkgs/by-name/yo/yocto-cooker/package.nix
index 8a2859585927..b165b62a8042 100644
--- a/pkgs/by-name/yo/yocto-cooker/package.nix
+++ b/pkgs/by-name/yo/yocto-cooker/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "yocto-cooker";
-  version = "1.5.0";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cpb-";
     repo = "yocto-cooker";
     tag = finalAttrs.version;
-    hash = "sha256-h4fmpYzErOiu5M7XHuqlRUvDpXUoOC0c/HGs9a5PZNg=";
+    hash = "sha256-Ft9mugieVTYQv0rXohnsfX3AJlrgg12JNP/N7cLSdmw=";
   };
 
   build-system = with python3Packages; [
