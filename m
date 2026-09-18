From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subsurface: 6.0.5576 -> 6.0.5707
Date: Fri, 18 Sep 2026 08:06:57 +0000
Message-ID: <564478.patch.a729c7ca9b8a@nixpkgs.nixlore.dev>
In-Reply-To: <564478@nixpkgs.nixlore.dev>
References: <564478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564478/commits/a729c7ca9b8a178c7f0d55591e87233151230b5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subsurface/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/subsurface/package.nix b/pkgs/by-name/su/subsurface/package.nix
index 6eb0faa2e8c6..0a4d95e5692f 100644
--- a/pkgs/by-name/su/subsurface/package.nix
+++ b/pkgs/by-name/su/subsurface/package.nix
@@ -23,14 +23,14 @@
 }:
 
 let
-  version = "6.0.5576";
+  version = "6.0.5707";
 
   subsurfaceSrc = (
     fetchFromGitHub {
       owner = "Subsurface";
       repo = "subsurface";
-      rev = "87a5ba9fd00712e71b90115b7566d4228a5c0d98";
-      hash = "sha256-ILy5M2m2rKPP77x7cMiqNzpd6NOnQS8UpqZemf/SHf4=";
+      rev = "bb47bfa2834dea073e5a709051dbda8405e3de16";
+      hash = "sha256-Z/hoCNCJyPENZdT87rxbirUTCumMhf7P0jLe5OddFEk=";
       fetchSubmodules = true;
     }
   );
