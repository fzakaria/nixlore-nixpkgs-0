From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polyphone: 2.5.1 -> 2.6.0
Date: Mon, 18 May 2026 20:16:50 +0000
Message-ID: <521700.patch.80edb21ba1de@nixpkgs.nixlore.dev>
In-Reply-To: <521700@nixpkgs.nixlore.dev>
References: <521700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521700/commits/80edb21ba1def8ea1983631ab0dda43100118250
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polyphone/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/polyphone/package.nix b/pkgs/by-name/po/polyphone/package.nix
index a451f30b3208..60045c8bc53d 100644
--- a/pkgs/by-name/po/polyphone/package.nix
+++ b/pkgs/by-name/po/polyphone/package.nix
@@ -14,14 +14,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.5.1";
+  version = "2.6.0";
   pname = "polyphone";
 
   src = fetchFromGitHub {
     owner = "davy7125";
     repo = "polyphone";
     tag = finalAttrs.version;
-    hash = "sha256-zs8fdHC1/bR2m05+SEmsMPyxATE/KHcAj57DNYt63rQ=";
+    hash = "sha256-uDEdeRIQIVKwmku9EXm6LLfpq2XGO5gNXuiJjlZ5Sj4=";
   };
 
   nativeBuildInputs = [
