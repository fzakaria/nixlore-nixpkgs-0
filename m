From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.snakemake-logger-plugin-rich: 0.4.1 -> 0.4.2
Date: Fri, 19 Jun 2026 22:01:58 +0000
Message-ID: <533448.patch.cd00ce769cfc@nixpkgs.nixlore.dev>
In-Reply-To: <533448@nixpkgs.nixlore.dev>
References: <533448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533448/commits/cd00ce769cfc48ece6911ffca7527ef07cd20c3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/snakemake-logger-plugin-rich/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/snakemake-logger-plugin-rich/default.nix b/pkgs/development/python-modules/snakemake-logger-plugin-rich/default.nix
index ea76afe73264..a5e094a715af 100644
--- a/pkgs/development/python-modules/snakemake-logger-plugin-rich/default.nix
+++ b/pkgs/development/python-modules/snakemake-logger-plugin-rich/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "snakemake-logger-plugin-rich";
-  version = "0.4.1";
+  version = "0.4.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
     owner = "cademirch";
     repo = "snakemake-logger-plugin-rich";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kMjzagM95Td529JU+qIxGStgJGctS08glrFo3CF+Ih8=";
+    hash = "sha256-vdPM1nRovZ5QhKudzCebMNMndzOWPvTmI5I1oTbzg9o=";
   };
 
   build-system = [
