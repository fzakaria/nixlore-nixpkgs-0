From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free42: 3.5.2 -> 3.5.4
Date: Sat, 21 Nov 2026 16:21:14 +0000
Message-ID: <591373.patch.a4705bbbc961@nixpkgs.nixlore.dev>
In-Reply-To: <591373@nixpkgs.nixlore.dev>
References: <591373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591373/commits/a4705bbbc9618993c12a29ad773b1d89ea6a2b0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free42/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/free42/package.nix b/pkgs/by-name/fr/free42/package.nix
index 39ba2c787bf4..b3683170a972 100644
--- a/pkgs/by-name/fr/free42/package.nix
+++ b/pkgs/by-name/fr/free42/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "free42";
-  version = "3.5.2";
+  version = "3.5.4";
 
   src = fetchurl {
     url = "https://thomasokken.com/free42/upstream/free42-nologo-${finalAttrs.version}.tgz";
-    hash = "sha256-JJjnbcTkVrpSCODbu7k7CYU3mJfUQYcp3PyglYmaZRk=";
+    hash = "sha256-crHhjsndjjQTv7p+SaLD5GqnQU8xcJT4dbR655beCQs=";
   };
 
   nativeBuildInputs = [
