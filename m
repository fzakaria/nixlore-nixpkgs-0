From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wxsqlite3: 4.12.8 -> 5.0.2
Date: Thu, 15 Oct 2026 19:14:13 +0000
Message-ID: <574565.patch.438221787ef2@nixpkgs.nixlore.dev>
In-Reply-To: <574565@nixpkgs.nixlore.dev>
References: <574565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574565/commits/438221787ef2b074334a75ff38be12f4564088d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxsqlite3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wx/wxsqlite3/package.nix b/pkgs/by-name/wx/wxsqlite3/package.nix
index 95f4bab588b1..26c43293ece7 100644
--- a/pkgs/by-name/wx/wxsqlite3/package.nix
+++ b/pkgs/by-name/wx/wxsqlite3/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wxsqlite3";
-  version = "4.12.8";
+  version = "5.0.2";
 
   src = fetchFromGitHub {
     owner = "utelle";
     repo = "wxsqlite3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sZRDEGxTf1Fl77gWma9vkUVDyFC7sC5L5/zJkmRQ4Es=";
+    hash = "sha256-C1TNPt9Po3d8AilbrtLcQ5mw5PvqQBq4D9WW7LwADLg=";
   };
 
   enableParallelBuilding = true;
