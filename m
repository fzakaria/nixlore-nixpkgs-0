From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.disposable-email-domains: 0.0.287 -> 0.0.292
Date: Sat, 07 Nov 2026 00:56:29 +0000
Message-ID: <584227.patch.762df6aa54ee@nixpkgs.nixlore.dev>
In-Reply-To: <584227@nixpkgs.nixlore.dev>
References: <584227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584227/commits/762df6aa54ee6ef78b69860cb740c56d23f182aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/disposable-email-domains/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/disposable-email-domains/default.nix b/pkgs/development/python-modules/disposable-email-domains/default.nix
index 1301c46b631f..ba08ec451889 100644
--- a/pkgs/development/python-modules/disposable-email-domains/default.nix
+++ b/pkgs/development/python-modules/disposable-email-domains/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "disposable-email-domains";
-  version = "0.0.287";
+  version = "0.0.292";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "disposable_email_domains";
     inherit (finalAttrs) version;
-    hash = "sha256-GbjoYo039WGVQy/q/Fsgv5WMnn9Dr8c352N6MsX5Wkw=";
+    hash = "sha256-/iAovql8Re9pHkb4E3ix9ZOyhHVKtFp8aQk8Oz5dKLU=";
   };
 
   build-system = [
