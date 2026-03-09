From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] jedit: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:36 +0000
Message-ID: <498095.patch.6b988ec3e153@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/6b988ec3e153e44ef924e8062ac7ded216bdd917
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jedit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/je/jedit/package.nix b/pkgs/by-name/je/jedit/package.nix
index 18ca338dc964..73e49bc05409 100644
--- a/pkgs/by-name/je/jedit/package.nix
+++ b/pkgs/by-name/je/jedit/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   ivyDeps = stdenv.mkDerivation {
-    name = "${finalAttrs.pname}-${finalAttrs.version}-ivy-deps";
+    name = "jedit-${finalAttrs.version}-ivy-deps";
     inherit (finalAttrs) src;
 
     nativeBuildInputs = [
