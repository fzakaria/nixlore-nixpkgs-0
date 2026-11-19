From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.disposable-email-domains: 0.0.292 -> 0.0.296
Date: Thu, 19 Nov 2026 03:13:35 +0000
Message-ID: <590207.patch.725276dc4ffa@nixpkgs.nixlore.dev>
In-Reply-To: <590207@nixpkgs.nixlore.dev>
References: <590207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590207/commits/725276dc4ffa64aa7debdfdf0ac08f473a659efd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/disposable-email-domains/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/disposable-email-domains/default.nix b/pkgs/development/python-modules/disposable-email-domains/default.nix
index aa9c17ecc7cf..c75e9e25ebcb 100644
--- a/pkgs/development/python-modules/disposable-email-domains/default.nix
+++ b/pkgs/development/python-modules/disposable-email-domains/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "disposable-email-domains";
-  version = "0.0.292";
+  version = "0.0.296";
   pyproject = true;
 
   # No tags on GitHub
   src = fetchPypi {
     pname = "disposable_email_domains";
     inherit (finalAttrs) version;
-    hash = "sha256-/iAovql8Re9pHkb4E3ix9ZOyhHVKtFp8aQk8Oz5dKLU=";
+    hash = "sha256-WIZVhHtOezX86DDy2485+8rrroz2MLjCW+yOSJMBVBQ=";
   };
 
   build-system = [
