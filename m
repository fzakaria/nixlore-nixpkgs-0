From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] groovy-language-server: modernize
Date: Thu, 12 Mar 2026 13:20:28 +0000
Message-ID: <499258.patch.7c00d2f01602@nixpkgs.nixlore.dev>
In-Reply-To: <499258@nixpkgs.nixlore.dev>
References: <499258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499258/commits/7c00d2f0160278974d1c69792a1e848530d0c100
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/groovy-language-server/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/groovy-language-server/package.nix b/pkgs/by-name/gr/groovy-language-server/package.nix
index e8052422f7d1..abfb75d6fa20 100644
--- a/pkgs/by-name/gr/groovy-language-server/package.nix
+++ b/pkgs/by-name/gr/groovy-language-server/package.nix
@@ -55,12 +55,12 @@ stdenv.mkDerivation (finalAttrs: rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/GroovyLanguageServer/groovy-language-server";
     description = "Groovy Language Server";
     longDescription = "Groovy Language Server";
-    license = licenses.asl20;
-    platforms = platforms.all;
-    maintainers = [ maintainers.guilvareux ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib; [ maintainers.guilvareux ];
   };
 })
