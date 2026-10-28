From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jet-pilot: 2.2.2 -> 2.2.3
Date: Wed, 28 Oct 2026 06:18:12 +0000
Message-ID: <579940.patch.a60e1e9d2e17@nixpkgs.nixlore.dev>
In-Reply-To: <579940@nixpkgs.nixlore.dev>
References: <579940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579940/commits/a60e1e9d2e1706e0576c86564dc84fb86f9373d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jet-pilot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jet-pilot/package.nix b/pkgs/by-name/je/jet-pilot/package.nix
index 05067ce5fbf7..b511b67d5e76 100644
--- a/pkgs/by-name/je/jet-pilot/package.nix
+++ b/pkgs/by-name/je/jet-pilot/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "jet-pilot";
-  version = "2.2.2";
+  version = "2.2.3";
 
   src = fetchurl {
     url = "https://github.com/unxsist/jet-pilot/releases/download/v${version}/JET.Pilot_${version}_amd64.AppImage";
-    hash = "sha256-GhXG9DtYW0qW3F2kRETTHTwha9vfFvODamMkGRhwx+4=";
+    hash = "sha256-80R/i7DNpzWGwNSHKPUUxnTGhaodHoCDoy4WN+VJOQ4=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
