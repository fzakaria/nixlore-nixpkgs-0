From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/93] convertx: remove superflous usage of pname
Date: Tue, 05 May 2026 18:05:00 +0000
Message-ID: <516961.patch.15ff9a43a716@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/15ff9a43a71694175f92d704d5818cc254d2cd53
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convertx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/convertx/package.nix b/pkgs/by-name/co/convertx/package.nix
index 153ab012903a..88aa2c981a9e 100644
--- a/pkgs/by-name/co/convertx/package.nix
+++ b/pkgs/by-name/co/convertx/package.nix
@@ -44,7 +44,7 @@ let
   };
 
   node_modules = stdenv.mkDerivation (finalAttrs: {
-    pname = "${pname}-node_modules";
+    pname = "convertx-node_modules";
     inherit version src;
 
     dontConfigure = true;
