From: "DOCtorActoAntohich" <doctoractoantohich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speedscope: darwin support
Date: Tue, 13 Oct 2026 22:47:46 +0000
Message-ID: <573813.patch.555e09a5d163@nixpkgs.nixlore.dev>
In-Reply-To: <573813@nixpkgs.nixlore.dev>
References: <573813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573813/commits/555e09a5d163bb3cb193c3f8a535b86996742466
X-GitHub-Login: DOCtorActoAntohich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speedscope/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/speedscope/package.nix b/pkgs/by-name/sp/speedscope/package.nix
index 3c59e76b7a5b..9f15143e7444 100644
--- a/pkgs/by-name/sp/speedscope/package.nix
+++ b/pkgs/by-name/sp/speedscope/package.nix
@@ -46,7 +46,7 @@ buildNpmPackage (finalAttrs: {
     description = "Fast and interactive web-based viewer for performance profiles";
     homepage = "https://github.com/jlfwong/speedscope";
     license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "speedscope";
     maintainers = with lib.maintainers; [ thomasjm ];
   };
