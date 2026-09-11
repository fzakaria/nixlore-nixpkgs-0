From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-info: add license
Date: Fri, 11 Sep 2026 01:40:46 +0000
Message-ID: <562071.patch.3b4a8d549ed6@nixpkgs.nixlore.dev>
In-Reply-To: <562071@nixpkgs.nixlore.dev>
References: <562071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562071/commits/3b4a8d549ed684a7ff5ae3ff9f8fc185b9ad3c9a
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/info/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/nix/info/default.nix b/pkgs/tools/nix/info/default.nix
index 00e6821ce7bd..ea8d28827222 100644
--- a/pkgs/tools/nix/info/default.nix
+++ b/pkgs/tools/nix/info/default.nix
@@ -56,5 +56,6 @@ stdenv.mkDerivation {
 
   meta = {
     platforms = lib.platforms.all;
+    license = lib.licenses.mit;
   };
 }
