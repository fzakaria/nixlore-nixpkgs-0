From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lato: fix URL
Date: Tue, 30 Dec 2025 06:42:46 +0000
Message-ID: <475240.patch.601418c2ad16@nixpkgs.nixlore.dev>
In-Reply-To: <475240@nixpkgs.nixlore.dev>
References: <475240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475240/commits/601418c2ad169f38cd6c0b6f39d7a64cfb272f93
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lato/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lato/package.nix b/pkgs/by-name/la/lato/package.nix
index c1fe2ae6499e..9b48987a8ec1 100644
--- a/pkgs/by-name/la/lato/package.nix
+++ b/pkgs/by-name/la/lato/package.nix
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation {
   version = "2.0";
 
   src = fetchzip {
-    url = "https://www.latofonts.com/download/Lato2OFL.zip";
+    url = "https://www.latofonts.com/files/Lato2OFL.zip";
     stripRoot = false;
     hash = "sha256-n1TsqigCQIGqyGLGTjLtjHuBf/iCwRlnqh21IHfAuXI=";
   };
