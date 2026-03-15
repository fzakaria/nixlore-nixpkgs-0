From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zepp-simulator: drop griffi-gh as maintainer
Date: Sun, 15 Mar 2026 13:20:22 +0000
Message-ID: <500061.patch.ad6b16acf510@nixpkgs.nixlore.dev>
In-Reply-To: <500061@nixpkgs.nixlore.dev>
References: <500061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500061/commits/ad6b16acf51021192c7003f0a0250051dd79824e
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zepp-simulator/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zepp-simulator/package.nix b/pkgs/by-name/ze/zepp-simulator/package.nix
index 6e565b6c33dc..98ce4d328ed0 100644
--- a/pkgs/by-name/ze/zepp-simulator/package.nix
+++ b/pkgs/by-name/ze/zepp-simulator/package.nix
@@ -169,7 +169,7 @@ stdenv.mkDerivation {
       "x86_64-linux"
       "aarch64-linux"
     ];
-    maintainers = with lib.maintainers; [ griffi-gh ];
+    maintainers = [ ];
     mainProgram = "simulator";
   };
 }
