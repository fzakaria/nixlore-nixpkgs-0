From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crewai: 1.15.17 -> 1.15.18
Date: Sat, 29 Aug 2026 14:26:31 +0000
Message-ID: <557712.patch.01d05bfa3052@nixpkgs.nixlore.dev>
In-Reply-To: <557712@nixpkgs.nixlore.dev>
References: <557712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557712/commits/01d05bfa30521b1c13aa440edd4a76ed052e2364
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crewai/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
index 6373066ca7b6..22ba8bb51314 100644
--- a/pkgs/development/python-modules/crewai/default.nix
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -59,7 +59,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai";
-  version = "1.15.17";
+  version = "1.15.18";
   pyproject = true;
   __structuredAttrs = true;
 
