From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wildmidi: 0.5.0 -> 0.5.1
Date: Sat, 05 Dec 2026 00:44:48 +0000
Message-ID: <597739.patch.ece11d31d9bb@nixpkgs.nixlore.dev>
In-Reply-To: <597739@nixpkgs.nixlore.dev>
References: <597739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597739/commits/ece11d31d9bba96a5658c95e1aed3829760ae199
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wildmidi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wildmidi/package.nix b/pkgs/by-name/wi/wildmidi/package.nix
index ce30cdbb8dfa..c51e3150c8f4 100644
--- a/pkgs/by-name/wi/wildmidi/package.nix
+++ b/pkgs/by-name/wi/wildmidi/package.nix
@@ -13,13 +13,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "wildmidi";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "Mindwerks";
     repo = "wildmidi";
     rev = "${pname}-${version}";
-    sha256 = "sha256-KFJW2m7TJ0RExK/C0XHyOefKGFLUszl7Jh6l10NjeHM=";
+    sha256 = "sha256-pJKRXsEGWP6wEU7m7xRZ+BeM1gsCJdbZkfbxKa25JEg=";
   };
 
   nativeBuildInputs = [ cmake ];
