From: "Daniel Thoren" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] doc: shorten description phrasing
Date: Fri, 26 Sep 2025 09:33:03 +0000
Message-ID: <446288.patch.adbc2d8a9dff@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/adbc2d8a9dffba82d9bbb6293fc8cb55b134830f
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: qzylinra <225773816+qzylinra@users.noreply.github.com>
---
 pkgs/development/interpreters/love/11.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index f4ab51f1892b..aa5a00472c37 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -126,7 +126,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "A framework for making 2D games in Lua";
+    description = "Framework for making 2D games in Lua";
     homepage = "https://love2d.org/";
     license = licenses.zlib;
     platforms = platforms.unix;
