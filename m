From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop gschwartz
Date: Sun, 22 Mar 2026 09:29:04 +0000
Message-ID: <502152.patch.8e77949010dd@nixpkgs.nixlore.dev>
In-Reply-To: <502152@nixpkgs.nixlore.dev>
References: <502152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502152/commits/8e77949010dd5ca0b7fcf272cb8f03f66b5d5ef9
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix        | 6 ------
 pkgs/by-name/ma/macs2/package.nix      | 2 +-
 pkgs/by-name/me/meme-suite/package.nix | 2 +-
 3 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fca8333325bf..a82e87791c47 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10079,12 +10079,6 @@
     keys = [ { fingerprint = "D1D3 37F6 CB32 02DC B9BA  337B F9D8 EABC F57E ED58"; } ];
     name = "Gabriel Santos";
   };
-  gschwartz = {
-    email = "gsch@pennmedicine.upenn.edu";
-    github = "GregorySchwartz";
-    githubId = 2490088;
-    name = "Gregory Schwartz";
-  };
   gtrunsec = {
     email = "gtrunsec@hardenedlinux.org";
     github = "GTrunSec";
diff --git a/pkgs/by-name/ma/macs2/package.nix b/pkgs/by-name/ma/macs2/package.nix
index fb98d61fb957..bfe64f51d3ae 100644
--- a/pkgs/by-name/ma/macs2/package.nix
+++ b/pkgs/by-name/ma/macs2/package.nix
@@ -56,6 +56,6 @@ python311.pkgs.buildPythonPackage rec {
     homepage = "https://github.com/macs3-project/MACS/";
     changelog = "https://github.com/macs3-project/MACS/releases/tag/v${version}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ gschwartz ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/me/meme-suite/package.nix b/pkgs/by-name/me/meme-suite/package.nix
index f6cd0ca87d58..24d5159b1f1f 100644
--- a/pkgs/by-name/me/meme-suite/package.nix
+++ b/pkgs/by-name/me/meme-suite/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     description = "Motif-based sequence analysis tools";
     homepage = "https://meme-suite.org/meme/meme-software/";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ gschwartz ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
