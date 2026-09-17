From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhttp: fix license
Date: Thu, 17 Sep 2026 10:17:38 +0000
Message-ID: <564164.patch.7a4e5b21f52a@nixpkgs.nixlore.dev>
In-Reply-To: <564164@nixpkgs.nixlore.dev>
References: <564164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564164/commits/7a4e5b21f52ae3b3b6c731b7f46a13e060feca04
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/rh/rHttp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rh/rHttp/package.nix b/pkgs/by-name/rh/rHttp/package.nix
index 71b4e9c3e46b..bd38ef45d118 100644
--- a/pkgs/by-name/rh/rHttp/package.nix
+++ b/pkgs/by-name/rh/rHttp/package.nix
@@ -19,7 +19,7 @@ buildGoModule {
   meta = {
     description = "Go REPL for HTTP";
     homepage = "https://github.com/1buran/rHttp";
-    license = lib.licenses.agpl3Plus;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
     mainProgram = "rhttp";
   };
