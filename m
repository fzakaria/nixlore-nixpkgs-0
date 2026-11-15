From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi: 10.6.109 -> 10.6.111
Date: Sun, 15 Nov 2026 13:03:06 +0000
Message-ID: <588592.patch.3896a5707c3d@nixpkgs.nixlore.dev>
In-Reply-To: <588592@nixpkgs.nixlore.dev>
References: <588592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588592/commits/3896a5707c3d2c7654451c502cd5bb017200e001
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unifi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unifi/package.nix b/pkgs/by-name/un/unifi/package.nix
index 432c593bd178..5b8974d4d4ac 100644
--- a/pkgs/by-name/un/unifi/package.nix
+++ b/pkgs/by-name/un/unifi/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unifi-controller";
-  version = "10.6.109";
+  version = "10.6.111";
 
   # See https://community.ui.com/releases or https://www.ui.com/download/unifi.
   #
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   # as well.
   src = fetchurl {
     url = "https://dl.ui.com/unifi/${finalAttrs.version}/unifi_sysvinit_all.deb";
-    hash = "sha256-u71RS3hsJ7/BPC4HXg7NOyedqxKqgAd7SzUcNQFmK/I=";
+    hash = "sha256-eUhUGo4SRh1M0G6AT2O2HcwF8cJGe0pioXuL22auA2I=";
   };
 
   nativeBuildInputs = [
