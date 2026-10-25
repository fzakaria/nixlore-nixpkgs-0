From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pve-tool: 0.1.2 -> 0.1.3
Date: Sun, 25 Oct 2026 09:34:36 +0000
Message-ID: <578715.patch.80b168daae45@nixpkgs.nixlore.dev>
In-Reply-To: <578715@nixpkgs.nixlore.dev>
References: <578715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578715/commits/80b168daae45af5a346de99982681340881456d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pve-tool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pv/pve-tool/package.nix b/pkgs/by-name/pv/pve-tool/package.nix
index 2bbcc0fe3def..3dc5ec629f55 100644
--- a/pkgs/by-name/pv/pve-tool/package.nix
+++ b/pkgs/by-name/pv/pve-tool/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pve-tool";
-  version = "0.1.2";
+  version = "0.1.3";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "liberodark";
     repo = "pve-tool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GorEZTTHUta5Q4OLVVhf8nsHwRXygcV4SL0fmUVlZIg=";
+    hash = "sha256-ZzHTtQv47ZWluMDbq4JNMze44lwSYGhsILUNS9TygDw=";
   };
 
-  cargoHash = "sha256-OXwkrNTdsbZWLnbF5G91vwVX/vv1l1WUobRzA8Oen8Y=";
+  cargoHash = "sha256-ZEemiy10NqZM700PgHxpNmkAUD29XLOYBy7xdYHpCt0=";
 
   nativeBuildInputs = [
     pkg-config
