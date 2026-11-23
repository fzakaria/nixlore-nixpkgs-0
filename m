From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu: 1.13.9 -> 1.13.10
Date: Mon, 23 Nov 2026 21:42:47 +0000
Message-ID: <592285.patch.5ffd9fa0be8d@nixpkgs.nixlore.dev>
In-Reply-To: <592285@nixpkgs.nixlore.dev>
References: <592285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592285/commits/5ffd9fa0be8d1aee94924f0f388e5b9de26d0110
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentofu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index bf3b9c6aa6fe..9d8f607f245e 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -16,13 +16,13 @@
 let
   package = buildGoModule (finalAttrs: {
     pname = "opentofu";
-    version = "1.13.9";
+    version = "1.13.10";
 
     src = fetchFromGitHub {
       owner = "opentofu";
       repo = "opentofu";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-FC2CQO7WnHRy02CHypa2a5grZ32ulobNUyg5VG3rWQI=";
+      hash = "sha256-hMg5nNIKu3TKdfwjsEL+6HACFG+HZ/ckoRdetiFzHyc=";
     };
 
     vendorHash = "sha256-NwHu+t6GFPCGMLt9PHdz+PMAzcrUBGXwmi5vvl2NsEw=";
