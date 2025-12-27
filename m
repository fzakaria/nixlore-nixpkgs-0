From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbake: 2.6.7 -> 2.7.0
Date: Sat, 27 Dec 2025 01:28:38 +0000
Message-ID: <474475.patch.a0b4de2f09f5@nixpkgs.nixlore.dev>
In-Reply-To: <474475@nixpkgs.nixlore.dev>
References: <474475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474475/commits/a0b4de2f09f51af6533aa7d6d556cbb8c3e7f169
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jb/jbake/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jb/jbake/package.nix b/pkgs/by-name/jb/jbake/package.nix
index 5ffaf9a58065..97e21420895f 100644
--- a/pkgs/by-name/jb/jbake/package.nix
+++ b/pkgs/by-name/jb/jbake/package.nix
@@ -7,12 +7,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.6.7";
+  version = "2.7.0";
   pname = "jbake";
 
   src = fetchzip {
     url = "https://github.com/jbake-org/jbake/releases/download/v${finalAttrs.version}/jbake-${finalAttrs.version}-bin.zip";
-    sha256 = "sha256-kikGnFsParq8g0dzzYtMr2vIJD2ie8PeF6TG2G5K7KE=";
+    hash = "sha256-oaTZEXrI208tVP+lLgz2bplXvM7yYbcNlfkAvdOJCik=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
