From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inform6: 6.44-r3 -> 6.44-r7
Date: Fri, 16 Oct 2026 08:07:36 +0000
Message-ID: <574751.patch.6fcd35a62489@nixpkgs.nixlore.dev>
In-Reply-To: <574751@nixpkgs.nixlore.dev>
References: <574751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574751/commits/6fcd35a62489266e533b61d1f605e857b9cc6f4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inform6/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/inform6/package.nix b/pkgs/by-name/in/inform6/package.nix
index b7a19b9b1309..349084396644 100644
--- a/pkgs/by-name/in/inform6/package.nix
+++ b/pkgs/by-name/in/inform6/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "inform6";
-  version = "6.44-r3";
+  version = "6.44-r7";
 
   src = fetchurl {
     url = "https://ifarchive.org/if-archive/infocom/compilers/inform6/source/inform-${finalAttrs.version}.tar.gz";
-    hash = "sha256-NVO1bvDRdQowkkr6tBhDYzu7yLPd47XaTOXBivGJplk=";
+    hash = "sha256-Ph+U5ccm9fWc8IZ1bcFOZqP9KB3brHXq1hHUWqV+S9s=";
   };
 
   buildInputs = [ perl ];
