From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsepol: 3.8.1 -> 3.9
Date: Wed, 16 Jul 2025 13:45:40 +0000
Message-ID: <425793.patch.19edec047b8a@nixpkgs.nixlore.dev>
In-Reply-To: <425793@nixpkgs.nixlore.dev>
References: <425793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425793/commits/19edec047b8ae69a90b902b9754a49179430fe33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsepol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libsepol/package.nix b/pkgs/by-name/li/libsepol/package.nix
index f04de97e9949..db253a7e0653 100644
--- a/pkgs/by-name/li/libsepol/package.nix
+++ b/pkgs/by-name/li/libsepol/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libsepol";
-  version = "3.8.1";
+  version = "3.9";
   se_url = "https://github.com/SELinuxProject/selinux/releases/download";
 
   outputs = [
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "${se_url}/${version}/libsepol-${version}.tar.gz";
-    sha256 = "sha256-DnhwUwX5VavUwGVNN6VHfuJjSat0254rA6eGiJeuHd8=";
+    sha256 = "sha256-umMLWeUMX7+endRes3NPNzz3jWidjBDFNxFMm9dp+i4=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isStatic ''
