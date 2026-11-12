From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpxtool: 0.38.0 -> 0.40.0
Date: Thu, 12 Nov 2026 19:16:14 +0000
Message-ID: <587320.patch.0aa143a056d8@nixpkgs.nixlore.dev>
In-Reply-To: <587320@nixpkgs.nixlore.dev>
References: <587320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587320/commits/0aa143a056d86a49a636c4a94feeb14a7a726351
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpxtool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vp/vpxtool/package.nix b/pkgs/by-name/vp/vpxtool/package.nix
index b543763b245e..e60070ee6ac0 100644
--- a/pkgs/by-name/vp/vpxtool/package.nix
+++ b/pkgs/by-name/vp/vpxtool/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vpxtool";
-  version = "0.38.0";
+  version = "0.40.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "francisdb";
     repo = "vpxtool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1R+8U41qYKQMdwT022GEB3qUwKaJ1IXyavBIjfNRDT8=";
+    hash = "sha256-Q89b206s3suHKGnFG5RyIZusyELhMKV73SIdNr6oEO0=";
   };
 
-  cargoHash = "sha256-hTJpVyzK+//AB950LmMXqR6Kq32Mg83Vr7WSTGwYwds=";
+  cargoHash = "sha256-p1n9k/1t8xoRgiowMhRDTWFxRboombZ9M2bGpNL9qE8=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
