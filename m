From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] eglexternalplatform: mark building on FreeBSD
Date: Fri, 20 Feb 2026 15:40:34 +0000
Message-ID: <492502.patch.b4b202e3b5f9@nixpkgs.nixlore.dev>
In-Reply-To: <492502@nixpkgs.nixlore.dev>
References: <492502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492502/commits/b4b202e3b5f963415cffc72b51cb071f692a97a1
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eg/eglexternalplatform/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/eg/eglexternalplatform/package.nix b/pkgs/by-name/eg/eglexternalplatform/package.nix
index 8fe33c583934..3208fbcd02eb 100644
--- a/pkgs/by-name/eg/eglexternalplatform/package.nix
+++ b/pkgs/by-name/eg/eglexternalplatform/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "EGL External Platform interface";
     homepage = "https://github.com/NVIDIA/eglexternalplatform";
     license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
     maintainers = with lib.maintainers; [ hedning ];
   };
 })
