From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vital: clarify license
Date: Mon, 01 Sep 2025 12:49:47 +0000
Message-ID: <439175.patch.2ed2556c0449@nixpkgs.nixlore.dev>
In-Reply-To: <439175@nixpkgs.nixlore.dev>
References: <439175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439175/commits/2ed2556c04493ca429d8391784d91d1655962409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vital/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vital/package.nix b/pkgs/by-name/vi/vital/package.nix
index a5c964cde693..e52b265c8bb7 100644
--- a/pkgs/by-name/vi/vital/package.nix
+++ b/pkgs/by-name/vi/vital/package.nix
@@ -73,8 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://vital.audio/";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = with licenses; [
-      unfree
-      gpl3Plus
+      unfree # https://vital.audio/eula/
     ];
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ PowerUser64 ];
