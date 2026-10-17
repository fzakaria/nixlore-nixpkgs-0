From: "Katsumi Takeuchi" <contact@recutita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] intel-compute-runtime: add recutita as maintainer
Date: Sat, 17 Oct 2026 07:17:35 +0000
Message-ID: <575159.patch.888fa893aeae@nixpkgs.nixlore.dev>
In-Reply-To: <575159@nixpkgs.nixlore.dev>
References: <575159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575159/commits/888fa893aeae4af7b4bfa89999b400e007067861
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-compute-runtime/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
index b7147f0bb4dc..b068a1dec975 100644
--- a/pkgs/by-name/in/intel-compute-runtime/package.nix
+++ b/pkgs/by-name/in/intel-compute-runtime/package.nix
@@ -81,6 +81,9 @@ stdenv.mkDerivation (finalAttrs: {
       "x86_64-linux"
       "aarch64-linux"
     ];
-    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    maintainers = with lib.maintainers; [
+      SuperSandro2000
+      recutita
+    ];
   };
 })
