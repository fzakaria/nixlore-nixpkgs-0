From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-container: add license
Date: Fri, 11 Sep 2026 04:54:22 +0000
Message-ID: <562137.patch.79911202e281@nixpkgs.nixlore.dev>
In-Reply-To: <562137@nixpkgs.nixlore.dev>
References: <562137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562137/commits/79911202e2810dad64a806fcfa65142e666a47cb
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-container/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-container/package.nix b/pkgs/by-name/ni/nixos-container/package.nix
index cd6da383696b..5f90f91bf7bc 100644
--- a/pkgs/by-name/ni/nixos-container/package.nix
+++ b/pkgs/by-name/ni/nixos-container/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   replaceVarsWith,
   perl,
   shadow,
@@ -46,5 +47,8 @@ replaceVarsWith {
       --fish ${./nixos-container-completion.fish}
   '';
 
-  meta.mainProgram = "nixos-container";
+  meta = {
+    mainProgram = "nixos-container";
+    license = lib.licenses.mit;
+  };
 }
