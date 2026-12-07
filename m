From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.custom-brand-icons: install chunked files
Date: Mon, 07 Dec 2026 00:50:43 +0000
Message-ID: <598530.patch.b6065fb8a571@nixpkgs.nixlore.dev>
In-Reply-To: <598530@nixpkgs.nixlore.dev>
References: <598530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598530/commits/b6065fb8a571abf0c45b2c36291866323dde7ed5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/custom-brand-icons/package.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix
index d1147d458b60..2b94be8f8d37 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix
@@ -29,7 +29,7 @@ buildNpmPackage (finalAttrs: {
     runHook preInstall
 
     mkdir $out/
-    cp -v dist/custom-brand-icons.js -t $out/
+    cp -v dist/*.js -t $out/
 
     runHook postInstall
   '';
