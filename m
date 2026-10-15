From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multitail: 7.1.5 -> 7.1.6
Date: Thu, 15 Oct 2026 07:36:34 +0000
Message-ID: <574327.patch.21a17e7bf1be@nixpkgs.nixlore.dev>
In-Reply-To: <574327@nixpkgs.nixlore.dev>
References: <574327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574327/commits/21a17e7bf1be617fa3fc024bdc976136db590841
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
(cherry picked from commit 0ccd66f392339ee78a04320e2f77cdeb881c31c1)
---
 pkgs/by-name/mu/multitail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/multitail/package.nix b/pkgs/by-name/mu/multitail/package.nix
index 5e6c95aa66bc..b914f36324da 100644
--- a/pkgs/by-name/mu/multitail/package.nix
+++ b/pkgs/by-name/mu/multitail/package.nix
@@ -8,14 +8,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "7.1.5";
+  version = "7.1.6";
   pname = "multitail";
 
   src = fetchFromGitHub {
     owner = "folkertvanheusden";
     repo = "multitail";
     rev = finalAttrs.version;
-    hash = "sha256-c9NlQLgHngNBbADZ6/legWFaKHJAQR/LZIfh8bJoc4Y=";
+    hash = "sha256-L8rpuiZrwWkAHIntTwqepVBYTcMuV494lFoS5YvJq8g=";
   };
 
   nativeBuildInputs = [
