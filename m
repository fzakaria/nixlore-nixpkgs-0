From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhttp: fix license
Date: Thu, 17 Sep 2026 10:50:37 +0000
Message-ID: <564170.patch.a476c225fc3d@nixpkgs.nixlore.dev>
In-Reply-To: <564170@nixpkgs.nixlore.dev>
References: <564170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564170/commits/a476c225fc3d7b0ad8c484701031e93c963bd42f
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/rh/rhttp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rh/rhttp/package.nix b/pkgs/by-name/rh/rhttp/package.nix
index d433cc931fb0..12ba07d0e99f 100644
--- a/pkgs/by-name/rh/rhttp/package.nix
+++ b/pkgs/by-name/rh/rhttp/package.nix
@@ -22,7 +22,7 @@ buildGoModule {
   meta = {
     description = "Go REPL for HTTP";
     homepage = "https://github.com/1buran/rHttp";
-    license = lib.licenses.agpl3Plus;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
     mainProgram = "rhttp";
   };
