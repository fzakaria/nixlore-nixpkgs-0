From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readeck: unpin nodejs
Date: Mon, 02 Nov 2026 13:46:19 +0000
Message-ID: <582236.patch.91725f0547dd@nixpkgs.nixlore.dev>
In-Reply-To: <582236@nixpkgs.nixlore.dev>
References: <582236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582236/commits/91725f0547dd3f8761b5322d237e5f82b275a749
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readeck/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/readeck/package.nix b/pkgs/by-name/re/readeck/package.nix
index 7dca275e3284..a7b5108ae3f4 100644
--- a/pkgs/by-name/re/readeck/package.nix
+++ b/pkgs/by-name/re/readeck/package.nix
@@ -3,7 +3,7 @@
   fetchFromCodeberg,
   fetchNpmDeps,
   buildGoModule,
-  nodejs_22,
+  nodejs,
   npmHooks,
   python3,
   templ,
@@ -23,7 +23,7 @@ buildGoModule (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    nodejs_22
+    nodejs
     npmHooks.npmConfigHook
     (python3.withPackages (ps: with ps; [ babel ]))
     templ
