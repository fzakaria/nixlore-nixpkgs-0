From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-bindata: 4.0.2 -> 4.0.3
Date: Mon, 23 Nov 2026 12:48:05 +0000
Message-ID: <592108.patch.6a94e00ea324@nixpkgs.nixlore.dev>
In-Reply-To: <592108@nixpkgs.nixlore.dev>
References: <592108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592108/commits/6a94e00ea32486f6452e965fdb58b1000a8d5164
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-bindata/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-bindata/package.nix b/pkgs/by-name/go/go-bindata/package.nix
index c50b6d6b5b41..24cc2fe10d8c 100644
--- a/pkgs/by-name/go/go-bindata/package.nix
+++ b/pkgs/by-name/go/go-bindata/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-bindata";
-  version = "4.0.2";
+  version = "4.0.3";
 
   src = fetchFromGitHub {
     owner = "kevinburke";
     repo = "go-bindata";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3/1RqJrv1fsPKsZpurp2dHsMg8FJBcFlI/pwwCf5H6E=";
+    hash = "sha256-cY4JeMXdDFLvwB3NrA72Fru21FMaL+fYTeW1Z/Hs7+c=";
   };
 
   vendorHash = null;
