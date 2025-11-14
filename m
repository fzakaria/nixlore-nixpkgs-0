From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lora: 3.021 -> .3021
Date: Fri, 14 Nov 2025 16:23:35 +0000
Message-ID: <461625.patch.0f0a0b11c6ce@nixpkgs.nixlore.dev>
In-Reply-To: <461625@nixpkgs.nixlore.dev>
References: <461625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461625/commits/0f0a0b11c6cefc209a4455e17246aeeadd03c7a0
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
