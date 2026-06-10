From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrdb: add nick-linux to maintainers
Date: Wed, 10 Jun 2026 02:19:20 +0000
Message-ID: <530184.patch.48e222204da1@nixpkgs.nixlore.dev>
In-Reply-To: <530184@nixpkgs.nixlore.dev>
References: <530184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530184/commits/48e222204da133a0fa720dfd2798f0e2b36ac17e
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xrdb/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xr/xrdb/package.nix b/pkgs/by-name/xr/xrdb/package.nix
index 653849f1f157..fe508438601f 100644
--- a/pkgs/by-name/xr/xrdb/package.nix
+++ b/pkgs/by-name/xr/xrdb/package.nix
@@ -52,7 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
       mitOpenGroup
     ];
     mainProgram = "xrdb";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      nick-linux
+    ];
     platforms = lib.platforms.unix;
   };
 })
