From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] maintainers: add superherointj
Date: Wed, 15 Apr 2026 12:35:40 +0000
Message-ID: <510288.patch.cedfbc75f635@nixpkgs.nixlore.dev>
In-Reply-To: <510288@nixpkgs.nixlore.dev>
References: <510288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510288/commits/cedfbc75f6359406fa4709ef79530486b1730e9d
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix b/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix
index a838351e50b8..8416057e3572 100644
--- a/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix
+++ b/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix
@@ -53,7 +53,7 @@ llama-cpp.overrideAttrs (oa: {
     homepage = "https://github.com/AmesianX/TurboQuant";
     license = lib.licenses.mit;
     mainProgram = "llama";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ superherointj ];
     platforms = lib.platforms.unix;
   };
 })
