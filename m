From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_garmindb:_3.8.0_=E2=86=92_4.0.1?=
Date: Tue, 01 Dec 2026 17:30:22 +0000
Message-ID: <596197.patch.42b0c2080c74@nixpkgs.nixlore.dev>
In-Reply-To: <596197@nixpkgs.nixlore.dev>
References: <596197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596197/commits/42b0c2080c744220b33c4eb0a008475531e3ce75
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/garmindb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/garmindb/package.nix b/pkgs/by-name/ga/garmindb/package.nix
index f03643b936df..82af205f8579 100644
--- a/pkgs/by-name/ga/garmindb/package.nix
+++ b/pkgs/by-name/ga/garmindb/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "garmindb";
-  version = "3.8.0";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tcgoetz";
     repo = "garmindb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iqZHm4C3MB4Qfkg8fBHu+fvt0tQ+2AyBziwrC5ZkcyU=";
+    hash = "sha256-cKh1bSzMYMGy4xJd5LSq/nJtz9dBhbOeM53n1lUYFT4=";
   };
 
   pythonRelaxDeps = [
