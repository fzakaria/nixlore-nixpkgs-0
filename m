From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdiskmark: 3.2.0 -> 3.3.0
Date: Fri, 12 Jun 2026 20:18:18 +0000
Message-ID: <531137.patch.1e63e85a180e@nixpkgs.nixlore.dev>
In-Reply-To: <531137@nixpkgs.nixlore.dev>
References: <531137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531137/commits/1e63e85a180ec8c7c8019aabeb035b5845bffd39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kdiskmark/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kd/kdiskmark/package.nix b/pkgs/by-name/kd/kdiskmark/package.nix
index 9b8b42fb21b3..46003e968649 100644
--- a/pkgs/by-name/kd/kdiskmark/package.nix
+++ b/pkgs/by-name/kd/kdiskmark/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "kdiskmark";
-  version = "3.2.0";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "jonmagon";
     repo = "kdiskmark";
     rev = finalAttrs.version;
-    hash = "sha256-b42PNUrG10RyGct6dPtdT89oO222tEovkSPoRcROfaQ=";
+    hash = "sha256-cdKkOe5BbzF8K+buwctsSMlw4ko0DrNHZ2HwJA9Det4=";
     fetchSubmodules = true;
   };
 
