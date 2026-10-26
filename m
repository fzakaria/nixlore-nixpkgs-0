From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blade-formatter: 1.44.4 -> 1.44.6
Date: Mon, 26 Oct 2026 10:28:31 +0000
Message-ID: <579169.patch.430f1002e394@nixpkgs.nixlore.dev>
In-Reply-To: <579169@nixpkgs.nixlore.dev>
References: <579169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579169/commits/430f1002e3945305a1cc7171a156dfa6c662997d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blade-formatter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blade-formatter/package.nix b/pkgs/by-name/bl/blade-formatter/package.nix
index 1d5341955d8e..a7aa367a4c29 100644
--- a/pkgs/by-name/bl/blade-formatter/package.nix
+++ b/pkgs/by-name/bl/blade-formatter/package.nix
@@ -16,18 +16,18 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "blade-formatter";
-  version = "1.44.4";
+  version = "1.44.6";
 
   src = fetchFromGitHub {
     owner = "shufo";
     repo = "blade-formatter";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/HuYfAf0JwDzWKpc6ymsfl6NjfwnnzduVX/LGwuE1uo=";
+    hash = "sha256-BU908gFul2CRYEq2lZ3Au1bHlTUa5Mky6ttxoxg0A14=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-gVAJO74lSwBaWS19/GeAPWUfRJIjeMA6Gqzk46VA8hU=";
+    hash = "sha256-P6UMN6506a7FKsdhEq5DpMrY/Pk3OWMuFLL2rW9r+1o=";
   };
 
   nativeBuildInputs = [
