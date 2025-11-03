From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alure: add maintainer iedame
Date: Mon, 03 Nov 2025 18:15:19 +0000
Message-ID: <458178.patch.51b6a91ad4d7@nixpkgs.nixlore.dev>
In-Reply-To: <458178@nixpkgs.nixlore.dev>
References: <458178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458178/commits/51b6a91ad4d753c054dffa42d22ca6479232671e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alure/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/al/alure/package.nix b/pkgs/by-name/al/alure/package.nix
index fa3260bf5d01..8dc838ea4ced 100644
--- a/pkgs/by-name/al/alure/package.nix
+++ b/pkgs/by-name/al/alure/package.nix
@@ -28,5 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/kcat/alure";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ iedame ];
   };
 })
