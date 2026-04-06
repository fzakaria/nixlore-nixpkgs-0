From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluent-reader: 1.1.4 -> 1.2.0
Date: Mon, 06 Apr 2026 08:26:54 +0000
Message-ID: <507207.patch.915ee8da09fe@nixpkgs.nixlore.dev>
In-Reply-To: <507207@nixpkgs.nixlore.dev>
References: <507207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507207/commits/915ee8da09fe7a3c18e6622d3322ab4fcc0be83f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluent-reader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fluent-reader/package.nix b/pkgs/by-name/fl/fluent-reader/package.nix
index 5db8ad84b852..b2a3e3e9cdec 100644
--- a/pkgs/by-name/fl/fluent-reader/package.nix
+++ b/pkgs/by-name/fl/fluent-reader/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "fluent-reader";
-  version = "1.1.4";
+  version = "1.2.0";
 
   src = fetchurl {
     url = "https://github.com/yang991178/fluent-reader/releases/download/v${version}/Fluent.Reader.${version}.AppImage";
-    hash = "sha256-2oLV9SWBNt0j1WAS6j4dobsUEpptjTubpr8pdOcIOY4=";
+    hash = "sha256-v9sj0xy6YalPZ49z8E6bczgzu9XmBuA1JK7/leKnvV4=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
