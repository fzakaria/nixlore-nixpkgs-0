From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyporscheconnectapi: 0.2.10 -> 0.2.11
Date: Sun, 15 Nov 2026 01:49:42 +0000
Message-ID: <588429.patch.1d437537f59b@nixpkgs.nixlore.dev>
In-Reply-To: <588429@nixpkgs.nixlore.dev>
References: <588429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588429/commits/1d437537f59ba2f95d4aa36ea74a990b51b253ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyporscheconnectapi/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyporscheconnectapi/default.nix b/pkgs/development/python-modules/pyporscheconnectapi/default.nix
index 29891ae246e6..4eaa8ce7b9d4 100644
--- a/pkgs/development/python-modules/pyporscheconnectapi/default.nix
+++ b/pkgs/development/python-modules/pyporscheconnectapi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyporscheconnectapi";
-  version = "0.2.10";
+  version = "0.2.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CJNE";
     repo = "pyporscheconnectapi";
     tag = finalAttrs.version;
-    hash = "sha256-iC+KzQS3KC/QuidoBEQzSVs+QCElcPHQpSCygcgHEXo=";
+    hash = "sha256-xApst/6NITRiIo5gAm0vKGbqBVF6V2Hjrr9duofpjqU=";
   };
 
   postPatch = ''
