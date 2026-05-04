From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adoptopenjdk-icedtea-web: add licenses
Date: Mon, 04 May 2026 09:01:33 +0000
Message-ID: <516388.patch.291be73bd48b@nixpkgs.nixlore.dev>
In-Reply-To: <516388@nixpkgs.nixlore.dev>
References: <516388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516388/commits/291be73bd48b3cdd1cb3e66b171545950ee38f3e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/adoptopenjdk/icedtea-web?tab=License-1-ov-file
---
 pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix b/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix
index 6695557259d2..001e25a8ef7c 100644
--- a/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix
+++ b/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix
@@ -88,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
       based on the NetX project.
     '';
     homepage = "https://github.com/adoptopenjdk/icedtea-web";
+    license = lib.licenses.WITH lib.licenses.gpl2Only lib.licenses.classpathException20;
     platforms = lib.platforms.linux;
   };
 })
