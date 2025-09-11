From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python3Packages.pip.meta.mainProgram: init
Date: Thu, 11 Sep 2025 16:38:02 +0000
Message-ID: <442086.patch.17a247bffc2e@nixpkgs.nixlore.dev>
In-Reply-To: <442086@nixpkgs.nixlore.dev>
References: <442086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442086/commits/17a247bffc2e75b7cb1e884e30b9d269d5adc5ad
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pip/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index 44760b668b17..dd789fdb9727 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -119,6 +119,7 @@ let
     };
 
     meta = {
+      mainProgram = "pip";
       description = "PyPA recommended tool for installing Python packages";
       license = with lib.licenses; [ mit ];
       homepage = "https://pip.pypa.io/";
