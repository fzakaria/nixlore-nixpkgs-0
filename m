From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wlock: add maintainer
Date: Tue, 04 Nov 2025 17:18:17 +0000
Message-ID: <458530.patch.8b18ceb27458@nixpkgs.nixlore.dev>
In-Reply-To: <458530@nixpkgs.nixlore.dev>
References: <458530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458530/commits/8b18ceb274580dbe70926fbde0618566678960ec
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlock/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wl/wlock/package.nix b/pkgs/by-name/wl/wlock/package.nix
index a11b00955c29..24d7462a648a 100644
--- a/pkgs/by-name/wl/wlock/package.nix
+++ b/pkgs/by-name/wl/wlock/package.nix
@@ -53,7 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     homepage = "https://codeberg.org/sewn/wlock";
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ fliegendewurst ];
+    maintainers = with lib.maintainers; [
+      fliegendewurst
+      yiyu
+    ];
     mainProgram = "wlock";
   };
 })
