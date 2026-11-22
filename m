From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supertux: 0.7.0 -> 0.7.0.2
Date: Sun, 22 Nov 2026 13:49:46 +0000
Message-ID: <591737.patch.6fb663f0f22e@nixpkgs.nixlore.dev>
In-Reply-To: <591737@nixpkgs.nixlore.dev>
References: <591737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591737/commits/6fb663f0f22ed58f131e07e5dcf20573d44ca24c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supertux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/supertux/package.nix b/pkgs/by-name/su/supertux/package.nix
index 57db6eef0b59..65138b534c5d 100644
--- a/pkgs/by-name/su/supertux/package.nix
+++ b/pkgs/by-name/su/supertux/package.nix
@@ -25,11 +25,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "supertux";
-  version = "0.7.0";
+  version = "0.7.0.2";
 
   src = fetchurl {
     url = "https://github.com/SuperTux/supertux/releases/download/v${finalAttrs.version}/SuperTux-v${finalAttrs.version}-Source.tar.gz";
-    hash = "sha256-MvxbmbmZTtWOWDQdbyHekldks4ElbhCFkRNt5TvDHaU=";
+    hash = "sha256-43hF4cPvpaCV8qH179WfHUR+Meo9s3/G3LljykOPvIc=";
   };
 
   nativeBuildInputs = [
