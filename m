From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jing-trang: add env variable to env for structuredAttrs
Date: Thu, 19 Feb 2026 00:14:26 +0000
Message-ID: <491922.patch.3241de0a8a00@nixpkgs.nixlore.dev>
In-Reply-To: <491922@nixpkgs.nixlore.dev>
References: <491922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491922/commits/3241de0a8a001c3e0f9f50cc4b15ab0d8bc5a8d9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jing-trang/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ji/jing-trang/package.nix b/pkgs/by-name/ji/jing-trang/package.nix
index d7c72c56232d..8e03b7f8d8e1 100644
--- a/pkgs/by-name/ji/jing-trang/package.nix
+++ b/pkgs/by-name/ji/jing-trang/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     saxon
   ];
 
-  CLASSPATH = "lib/saxon.jar";
+  env.CLASSPATH = "lib/saxon.jar";
 
   patches = [
     ./no-git-during-build.patch
