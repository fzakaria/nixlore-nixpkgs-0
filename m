From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash-supergenpass: 0-unstable-2024-03-24 -> 0-unstable-2026-04-09
Date: Thu, 09 Apr 2026 09:38:31 +0000
Message-ID: <508263.patch.5a3f11e514d8@nixpkgs.nixlore.dev>
In-Reply-To: <508263@nixpkgs.nixlore.dev>
References: <508263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508263/commits/5a3f11e514d87ae37cc3e4dce6d8116313d98200
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bash-supergenpass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bash-supergenpass/package.nix b/pkgs/by-name/ba/bash-supergenpass/package.nix
index fc4d012132a9..a1fe99552bbd 100644
--- a/pkgs/by-name/ba/bash-supergenpass/package.nix
+++ b/pkgs/by-name/ba/bash-supergenpass/package.nix
@@ -11,15 +11,15 @@
 
 stdenv.mkDerivation {
   pname = "bash-supergenpass";
-  version = "0-unstable-2024-03-24";
+  version = "0-unstable-2026-04-09";
 
   nativeBuildInputs = [ makeWrapper ];
 
   src = fetchFromGitHub {
     owner = "lanzz";
     repo = "bash-supergenpass";
-    rev = "03416ad4d753d825acd0443a01ac13d385d5e048";
-    sha256 = "Q+xmT72UFCc71K87mAzpyTmEIXjR9SqX0xzmQfi5P9k=";
+    rev = "0d1e6d7f1f0ea8d1f5bd609013651ea2c32386f0";
+    sha256 = "T9cPMeGIbCfqkGylNObeg2RFBS0zFmmJNED5VRaUCoo=";
   };
 
   installPhase = ''
