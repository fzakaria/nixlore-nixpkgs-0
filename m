From: "utopiatopia" <98685984+utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cemu-ti: add all unix platforms
Date: Sat, 09 Aug 2025 09:18:08 +0000
Message-ID: <432217.patch.f42832dbaad7@nixpkgs.nixlore.dev>
In-Reply-To: <432217@nixpkgs.nixlore.dev>
References: <432217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432217/commits/f42832dbaad75263983ebef061537adf745365f1
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/cemu-ti/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/applications/science/math/cemu-ti/default.nix b/pkgs/applications/science/math/cemu-ti/default.nix
index 896cb8d9c84b..bb900c3f3d47 100644
--- a/pkgs/applications/science/math/cemu-ti/default.nix
+++ b/pkgs/applications/science/math/cemu-ti/default.nix
@@ -46,11 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://ce-programming.github.io/CEmu";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ ];
-    platforms = [
-      "x86_64-linux"
-      "x86_64-darwin"
-      "aarch64-linux"
-    ];
+    platforms = lib.platforms.unix;
     broken = stdenv.hostPlatform.isDarwin || (stdenv.system == "x86_64-linux");
   };
 })
