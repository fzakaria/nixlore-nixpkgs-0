From: "Daniel Thoren" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] love: update meta block
Date: Fri, 26 Sep 2025 09:33:05 +0000
Message-ID: <446288.patch.e0d9e2328c7f@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/e0d9e2328c7f026204a0a8c371db359c800b51c4
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: qzylinra <225773816+qzylinra@users.noreply.github.com>
---
 pkgs/development/interpreters/love/11.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index 2eb6f26626d2..c3dfecdcc287 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -128,7 +128,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Framework for making 2D games in Lua";
     homepage = "https://love2d.org/";
-    license = licenses.zlib;
+    license = lib.licenses.zlib;
     platforms = platforms.unix;
     mainProgram = "love";
     maintainers = with maintainers; [
