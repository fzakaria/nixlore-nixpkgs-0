From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lorawan-connection: 1.3.2 -> 1.4.0
Date: Thu, 10 Dec 2026 07:35:29 +0000
Message-ID: <600203.patch.0814fe44b1b5@nixpkgs.nixlore.dev>
In-Reply-To: <600203@nixpkgs.nixlore.dev>
References: <600203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600203/commits/0814fe44b1b56e8d0841c537e79e319b6e49bd47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/lorawan-connection/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lorawan-connection/default.nix b/pkgs/development/python-modules/lorawan-connection/default.nix
index 1bf0fa7ef1bf..0d8a84fc8037 100644
--- a/pkgs/development/python-modules/lorawan-connection/default.nix
+++ b/pkgs/development/python-modules/lorawan-connection/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lorawan-connection";
-  version = "1.3.2";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "lorawan-connection";
     tag = finalAttrs.version;
-    hash = "sha256-Q3E0YEAf5169+URxVpeicObuY6CNuWnDMrg8F8oYKCw=";
+    hash = "sha256-NwEiguxm94IGjhCBfiJ/5ETJeWNI8+j9kty6+6kdSAQ=";
   };
 
   build-system = [ hatchling ];
