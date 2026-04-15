From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] llama-cpp-turboquant-amesianx: init at 1.6.0
Date: Wed, 15 Apr 2026 12:35:41 +0000
Message-ID: <510288.patch.b18bd6a26ac9@nixpkgs.nixlore.dev>
In-Reply-To: <510288@nixpkgs.nixlore.dev>
References: <510288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510288/commits/b18bd6a26ac953154ddf43a342b24c855350be86
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AmesianX/TurboQuant/releases/tag/v1.6.0
---
 pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix b/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix
index 8416057e3572..80566f277f6f 100644
--- a/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix
+++ b/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix
@@ -20,12 +20,10 @@ llama-cpp.overrideAttrs (oa: {
     '';
   };
 
-  npmDepsHash = "sha256-RAFtsbBGBjteCt5yXhrmHL39rIDJMCFBETgzId2eRRk=";
+  npmDepsHash = "sha256-f13UBug5CGvMAge+ArkgRzNYCeOeIbIOVLdjgobMhJM=";
 
   strictDeps = true;
 
-  __structuredAttrs = false;
-
   cmakeFlags = oa.cmakeFlags ++ [
     # Disables automatic use of ccache or sccache — compiler caching tools that speed up rebuilds by caching compilation results
     (lib.cmakeBool "GGML_CCACHE" false)
@@ -53,7 +51,7 @@ llama-cpp.overrideAttrs (oa: {
     homepage = "https://github.com/AmesianX/TurboQuant";
     license = lib.licenses.mit;
     mainProgram = "llama";
-    maintainers = with lib.maintainers; [ superherointj ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
