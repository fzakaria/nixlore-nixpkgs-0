From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/58] empire-compiler: correct license to GPL-3.0-only
Date: Sat, 26 Sep 2026 23:29:38 +0000
Message-ID: <567277.patch.07fa21629961@nixpkgs.nixlore.dev>
In-Reply-To: <567277@nixpkgs.nixlore.dev>
References: <567277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567277/commits/07fa2162996129c9194e235ec68a28efde33fc9f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/empire-compiler/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/em/empire-compiler/package.nix b/pkgs/by-name/em/empire-compiler/package.nix
index 9ddb8dff2123..0d8d8f9ab220 100644
--- a/pkgs/by-name/em/empire-compiler/package.nix
+++ b/pkgs/by-name/em/empire-compiler/package.nix
@@ -35,7 +35,7 @@ buildDotnetModule (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/BC-SECURITY/Empire-Compiler";
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];
     description = "C# Compiler for Empire";
     maintainers = with lib.maintainers; [
