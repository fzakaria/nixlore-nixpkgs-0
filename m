From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.troposphere: 4.10.2 -> 4.11.1
Date: Fri, 25 Sep 2026 21:35:21 +0000
Message-ID: <566968.patch.6c96c5d24cf9@nixpkgs.nixlore.dev>
In-Reply-To: <566968@nixpkgs.nixlore.dev>
References: <566968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566968/commits/6c96c5d24cf96b4ea9721160b68f3141cfe80513
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/troposphere/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/troposphere/default.nix b/pkgs/development/python-modules/troposphere/default.nix
index b4c3c7797687..85bc68037fea 100644
--- a/pkgs/development/python-modules/troposphere/default.nix
+++ b/pkgs/development/python-modules/troposphere/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "troposphere";
-  version = "4.10.2";
+  version = "4.11.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "cloudtools";
     repo = "troposphere";
     tag = finalAttrs.version;
-    hash = "sha256-o8Wq1kRBg4yFozQo02jlR5huBtpuLGZLTkLG5LuoI8s=";
+    hash = "sha256-QdynToUT9qZ0aOmydtIgTMq0K7aCmeIY1HFL+IZ8IlI=";
   };
 
   build-system = [ setuptools ];
