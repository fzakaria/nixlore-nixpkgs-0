From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua5_4: 5.4.7 -> 5.4.9
Date: Fri, 02 Oct 2026 02:36:44 +0000
Message-ID: <569266.patch.7f65b543e76f@nixpkgs.nixlore.dev>
In-Reply-To: <569266@nixpkgs.nixlore.dev>
References: <569266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569266/commits/7f65b543e76f3c5e656bf785427a19fe54ecc913
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
index 68642e38678a..a0af509f6ef8 100644
--- a/pkgs/development/interpreters/lua-5/default.nix
+++ b/pkgs/development/interpreters/lua-5/default.nix
@@ -128,8 +128,8 @@ rec {
 
   lua5_4 = callPackage ./interpreter.nix {
     self = lua5_4;
-    version = "5.4.7";
-    hash = "sha256-n79eKO+GxphY9tPTTszDLpEcGii0Eg/z6EqqcM+/HjA=";
+    version = "5.4.9";
+    hash = "sha256-IzW2xYKlJlT5RhK/ENL0ZygF0FMpqmVosdjNnlxvuOY=";
     makeWrapper = makeBinaryWrapper;
     inherit passthruFun;
 
