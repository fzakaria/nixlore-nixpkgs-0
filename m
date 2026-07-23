From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stackit-iaas: 1.4.0 -> 1.5.0
Date: Thu, 23 Jul 2026 18:13:00 +0000
Message-ID: <544947.patch.e8a58c358032@nixpkgs.nixlore.dev>
In-Reply-To: <544947@nixpkgs.nixlore.dev>
References: <544947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544947/commits/e8a58c358032163b6edf135dafc21b3517958a10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stackit-iaas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-iaas/default.nix b/pkgs/development/python-modules/stackit-iaas/default.nix
index 580cf78b99de..19276fc23c73 100644
--- a/pkgs/development/python-modules/stackit-iaas/default.nix
+++ b/pkgs/development/python-modules/stackit-iaas/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "stackit-iaas";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "stackit_iaas";
     inherit (finalAttrs) version;
-    hash = "sha256-k1I7I0QjUMfr79kSlIXEwqU59pSpw2oPjt+rqYYgV+o=";
+    hash = "sha256-ImLGPbL7C9cHI3ia9vM+u/1nGhRmKGujSeLn7979byI=";
   };
 
   build-system = [ hatchling ];
