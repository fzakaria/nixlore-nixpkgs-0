From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volt: 1.5.0 -> 1.5.1
Date: Thu, 26 Feb 2026 09:02:15 +0000
Message-ID: <494297.patch.e655daf805cf@nixpkgs.nixlore.dev>
In-Reply-To: <494297@nixpkgs.nixlore.dev>
References: <494297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494297/commits/e655daf805cfd49b0eae0c21ca62f47fc11a3da3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/volt/package.nix b/pkgs/by-name/vo/volt/package.nix
index fae896c4273c..ae6a213f2724 100644
--- a/pkgs/by-name/vo/volt/package.nix
+++ b/pkgs/by-name/vo/volt/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "volt";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "hqnna";
     repo = "volt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o/wMeZca7ttTwRSqp5l6XmurDT1oClq7nvfv6WgnSj8=";
+    hash = "sha256-P14jLoONO3eFJ6DzHigAkZXZ++gcBHpJuK7+sVcBARM=";
   };
 
-  cargoHash = "sha256-HIae9ZpFsa/XCkoesAaiWaotNloYCz+Km9cICM6r4qE=";
+  cargoHash = "sha256-3E4fZRxB+kF4fW7WCl+sLkDaQt0Z0tgGfzixvSNZP1c=";
 
   meta = {
     description = "Ergonomic terminal settings editor for the Amp coding agent";
