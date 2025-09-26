From: "Daniel Thoren" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] love: refactor meta block
Date: Fri, 26 Sep 2025 09:33:04 +0000
Message-ID: <446288.patch.c76aa6025165@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/c76aa6025165c590b47d0d5da649d427cea6ffee
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: qzylinra <225773816+qzylinra@users.noreply.github.com>
---
 pkgs/development/interpreters/love/11.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index aa5a00472c37..2eb6f26626d2 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -125,7 +125,7 @@ stdenv.mkDerivation rec {
     install_name_tool -add_rpath "@loader_path/../lib" "$out/bin/love" || true
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Framework for making 2D games in Lua";
     homepage = "https://love2d.org/";
     license = licenses.zlib;
