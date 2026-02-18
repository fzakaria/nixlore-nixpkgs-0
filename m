From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/44] i3-auto-layout: switch to hash
Date: Wed, 18 Feb 2026 16:32:54 +0000
Message-ID: <491803.patch.13b7319dbabc@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/13b7319dbabc6b48d2e2d5882fdd5ac1c45f77ab
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3-auto-layout/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/i3/i3-auto-layout/package.nix b/pkgs/by-name/i3/i3-auto-layout/package.nix
index 79fa99d77037..754b502d8372 100644
--- a/pkgs/by-name/i3/i3-auto-layout/package.nix
+++ b/pkgs/by-name/i3/i3-auto-layout/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage {
     owner = "chmln";
     repo = "i3-auto-layout";
     rev = "9e41eb3891991c35b7d35c9558e788899519a983";
-    sha256 = "sha256-gpVYVyh+2y4Tttvw1SuCf7mx/nxR330Ob2R4UmHZSJs=";
+    hash = "sha256-gpVYVyh+2y4Tttvw1SuCf7mx/nxR330Ob2R4UmHZSJs=";
   };
 
   cargoHash = "sha256-oKpcYhD9QNW+8gFVybDEnz58cZ+2Bf4bwYuflXiJ1jc=";
