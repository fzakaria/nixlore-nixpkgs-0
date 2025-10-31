From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lora: 3.021 -> .3021
Date: Fri, 31 Oct 2025 22:08:48 +0000
Message-ID: <457366.patch.25e6e9dd08dd@nixpkgs.nixlore.dev>
In-Reply-To: <457366@nixpkgs.nixlore.dev>
References: <457366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457366/commits/25e6e9dd08dd13b58378d7907ff076d9d5f2c1be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lora/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/lora/package.nix b/pkgs/by-name/lo/lora/package.nix
index d8666f5b6a28..e28e67ad0b12 100644
--- a/pkgs/by-name/lo/lora/package.nix
+++ b/pkgs/by-name/lo/lora/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "lora";
-  version = "3.021";
+  version = ".3021";
 
   src = fetchFromGitHub {
     owner = "cyrealtype";
