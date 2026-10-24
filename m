From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi: 10.6.106 -> 10.6.109
Date: Sat, 24 Oct 2026 01:03:48 +0000
Message-ID: <578112.patch.1b973b83fccd@nixpkgs.nixlore.dev>
In-Reply-To: <578112@nixpkgs.nixlore.dev>
References: <578112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578112/commits/1b973b83fccda5200ea3a51ab92e508cb5c5b46a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unifi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unifi/package.nix b/pkgs/by-name/un/unifi/package.nix
index cdf3a1019c7b..432c593bd178 100644
--- a/pkgs/by-name/un/unifi/package.nix
+++ b/pkgs/by-name/un/unifi/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unifi-controller";
-  version = "10.6.106";
+  version = "10.6.109";
 
   # See https://community.ui.com/releases or https://www.ui.com/download/unifi.
   #
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   # as well.
   src = fetchurl {
     url = "https://dl.ui.com/unifi/${finalAttrs.version}/unifi_sysvinit_all.deb";
-    hash = "sha256-6Ttw5zuZg8Xk0KjMwtXRm4bbBeePmowYUMr4msBpskA=";
+    hash = "sha256-u71RS3hsJ7/BPC4HXg7NOyedqxKqgAd7SzUcNQFmK/I=";
   };
 
   nativeBuildInputs = [
