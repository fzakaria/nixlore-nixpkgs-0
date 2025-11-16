From: "masrlinu" <5259918+masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cryptomator: ${pname} -> cryptomator
Date: Sun, 16 Nov 2025 02:23:28 +0000
Message-ID: <462118.patch.6ed523ac9931@nixpkgs.nixlore.dev>
In-Reply-To: <462118@nixpkgs.nixlore.dev>
References: <462118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462118/commits/6ed523ac9931155bbac27838135814f14c8c0cd9
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/462118#discussion_r2568457223
---
 pkgs/by-name/cr/cryptomator/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/cryptomator/package.nix b/pkgs/by-name/cr/cryptomator/package.nix
index ce778d581e42..ef89315ca6cd 100644
--- a/pkgs/by-name/cr/cryptomator/package.nix
+++ b/pkgs/by-name/cr/cryptomator/package.nix
@@ -44,7 +44,7 @@ maven.buildMavenPackage rec {
     cp target/libs/* $out/share/cryptomator/libs/
     cp target/mods/* target/cryptomator-*.jar $out/share/cryptomator/mods/
 
-    makeShellWrapper ${jdk}/bin/java $out/bin/${pname} \
+    makeShellWrapper ${jdk}/bin/java $out/bin/cryptomator \
       --add-flags "--enable-preview" \
       --add-flags "--enable-native-access=org.cryptomator.jfuse.linux.amd64,org.purejava.appindicator" \
       --add-flags "--class-path '$out/share/cryptomator/libs/*'" \
