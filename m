From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] yosys: fix click import in installed python scripts
Date: Thu, 10 Sep 2026 19:20:44 +0000
Message-ID: <561980.patch.200252e25e80@nixpkgs.nixlore.dev>
In-Reply-To: <561980@nixpkgs.nixlore.dev>
References: <561980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561980/commits/200252e25e8001fc9a3f4f2cfd0ca4ff15aeac21
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yosys/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
index 60c26569131b..3accb2c0a4d9 100644
--- a/pkgs/by-name/yo/yosys/package.nix
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -122,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ]
   ++ lib.optionals enablePython [
-    python3
+    pythonEnv
   ];
 
   cmakeFlags = [
