From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crackql: unstable-20230818 -> 1.0
Date: Sat, 30 Aug 2025 03:00:37 +0000
Message-ID: <438500.patch.c86ad6e888d8@nixpkgs.nixlore.dev>
In-Reply-To: <438500@nixpkgs.nixlore.dev>
References: <438500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438500/commits/c86ad6e888d87e894f0119dca1b2d35c49ca7477
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crackql/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/crackql/package.nix b/pkgs/by-name/cr/crackql/package.nix
index 7bbc573c3b77..658e1c8adad5 100644
--- a/pkgs/by-name/cr/crackql/package.nix
+++ b/pkgs/by-name/cr/crackql/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "crackql";
-  version = "unstable-20230818";
+  version = "1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -15,7 +15,7 @@ python3.pkgs.buildPythonApplication {
     # rev = "refs/tags/${version}";
     # Switch to tag with the next update
     rev = "ac26a44c2dd201f65da0d1c3f95eaf776ed1b2dd";
-    hash = "sha256-XlHbGkwdOV1nobjtQP/M3IIEuzXHBuwf52EsXf3MWoM=";
+    hash = "sha256-sQbaOCdMqc+OTaGalD+er2j9YiwVNg4V4w/utGsfBrA=";
   };
 
   pythonRelaxDeps = [
