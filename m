From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify-qt: 4.0.3 -> 4.0.4
Date: Fri, 01 May 2026 16:08:45 +0000
Message-ID: <515524.patch.34ca0d3b2d33@nixpkgs.nixlore.dev>
In-Reply-To: <515524@nixpkgs.nixlore.dev>
References: <515524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515524/commits/34ca0d3b2d33eda895fe75c7a486f8907c3a60ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify-qt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spotify-qt/package.nix b/pkgs/by-name/sp/spotify-qt/package.nix
index 726e924dc361..51a4c5e79edb 100644
--- a/pkgs/by-name/sp/spotify-qt/package.nix
+++ b/pkgs/by-name/sp/spotify-qt/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spotify-qt";
-  version = "4.0.3";
+  version = "4.0.4";
 
   src = fetchFromGitHub {
     owner = "kraxarn";
     repo = "spotify-qt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gvSNgXUciO9U20iC9ZtyPPoFYLPzXjoRCIPkenYPe70=";
+    hash = "sha256-5stDBpt+TJGihrmEVt0kB4Aiez7wIpqm4P6RnSDquxM=";
   };
 
   postPatch = ''
