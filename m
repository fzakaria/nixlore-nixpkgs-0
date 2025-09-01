From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pip.meta.mainProgram: init
Date: Mon, 01 Sep 2025 14:14:26 +0000
Message-ID: <439208.patch.e7263d832ba0@nixpkgs.nixlore.dev>
In-Reply-To: <439208@nixpkgs.nixlore.dev>
References: <439208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439208/commits/e7263d832ba08bf0f9fe69ba8e637d85456aa15d
X-GitHub-Login: alyssais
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
