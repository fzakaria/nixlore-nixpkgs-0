From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polysh: 1.0.8 -> 1.1.0
Date: Thu, 26 Nov 2026 17:20:37 +0000
Message-ID: <593727.patch.6985f834c280@nixpkgs.nixlore.dev>
In-Reply-To: <593727@nixpkgs.nixlore.dev>
References: <593727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593727/commits/6985f834c2804d5736953131038978e599c354c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polysh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/polysh/package.nix b/pkgs/by-name/po/polysh/package.nix
index 0af5cf0d5551..78e79c8c4051 100644
--- a/pkgs/by-name/po/polysh/package.nix
+++ b/pkgs/by-name/po/polysh/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "polysh";
-  version = "1.0.8";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "innogames";
     repo = "polysh";
     tag = "polysh-${finalAttrs.version}";
-    hash = "sha256-NmTjiE1sxqxkgw46GxXlB6tiSX6a9PvQ0WQve3CkJlg=";
+    hash = "sha256-lxi5JOeZbG9aDGI3HTDRajfhsvodRGYC0ApiWSs6sH8=";
   };
 
   build-system = with python3Packages; [
