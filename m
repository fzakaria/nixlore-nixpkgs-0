From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nexusformat: 2.1.0 -> 2.2.0
Date: Sat, 05 Dec 2026 00:43:47 +0000
Message-ID: <597738.patch.eaf5ad3bb9a5@nixpkgs.nixlore.dev>
In-Reply-To: <597738@nixpkgs.nixlore.dev>
References: <597738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597738/commits/eaf5ad3bb9a56a03fd96d56a63e113317247bc2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nexusformat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nexusformat/default.nix b/pkgs/development/python-modules/nexusformat/default.nix
index 8c38ab35cb2d..6885be8a5e33 100644
--- a/pkgs/development/python-modules/nexusformat/default.nix
+++ b/pkgs/development/python-modules/nexusformat/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nexusformat";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     tag = "v${finalAttrs.version}";
     owner = "nexpy";
     repo = "nexusformat";
-    hash = "sha256-WuGVJsjw7gekNxz+3O33dG7JLC6ee6BuIT9u7lvhAhw=";
+    hash = "sha256-xMOpzBVYFFkRk29J/OixbexARL2TZ1QSETpLxRubQCQ=";
   };
 
   build-system = [
