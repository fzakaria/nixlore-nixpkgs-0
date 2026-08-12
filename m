From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dokieli: fix homepage URL redirect
Date: Wed, 12 Aug 2026 16:09:11 +0000
Message-ID: <551931.patch.2e6c773e3a16@nixpkgs.nixlore.dev>
In-Reply-To: <551931@nixpkgs.nixlore.dev>
References: <551931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551931/commits/2e6c773e3a1647987ee89ec83ced024a78571548
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3fad2800913e33fd51513ef7f50be8c189bbaf01)
---
 pkgs/by-name/do/dokieli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index ebaf2ba4e4ab..b3efb73d4b8b 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Clientside editor for decentralised article publishing, annotations and social interactions";
-    homepage = "https://github.com/linkeddata/dokieli";
+    homepage = "https://github.com/dokieli/dokieli";
     license = with lib.licenses; [
       cc-by-40
       mit
