From: "thelolcoder2007" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] didder: Fix unreproducible build
Date: Thu, 03 Dec 2026 14:37:38 +0000
Message-ID: <597073.patch.a811c991b20e@nixpkgs.nixlore.dev>
In-Reply-To: <597073@nixpkgs.nixlore.dev>
References: <597073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597073/commits/a811c991b20eca637f389e077e4152408489a5ad
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/didder/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/didder/package.nix b/pkgs/by-name/di/didder/package.nix
index a2fea47a8ea8..c118700d050b 100644
--- a/pkgs/by-name/di/didder/package.nix
+++ b/pkgs/by-name/di/didder/package.nix
@@ -21,7 +21,7 @@ buildGoModule (finalAttrs: {
   nativeBuildInputs = [ pandoc ];
 
   postBuild = ''
-    make man
+    make man DATE="January 01, 1970"
   '';
 
   postInstall = ''
