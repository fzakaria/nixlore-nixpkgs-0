From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] maintainers: add superherointj
Date: Wed, 15 Apr 2026 12:35:42 +0000
Message-ID: <510288.patch.7146d46be221@nixpkgs.nixlore.dev>
In-Reply-To: <510288@nixpkgs.nixlore.dev>
References: <510288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510288/commits/7146d46be2211f9c608fbefd9d723b04d3d7935a
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix b/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix
index 80566f277f6f..2a041d4f32fb 100644
--- a/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix
+++ b/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix
@@ -51,7 +51,7 @@ llama-cpp.overrideAttrs (oa: {
     homepage = "https://github.com/AmesianX/TurboQuant";
     license = lib.licenses.mit;
     mainProgram = "llama";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ superherointj ];
     platforms = lib.platforms.unix;
   };
 })
