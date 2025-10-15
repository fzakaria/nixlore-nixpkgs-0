From: "Reylak" <ANGULO18112008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] refined commit
Date: Wed, 15 Oct 2025 13:18:55 +0000
Message-ID: <452256.patch.46fb80befa6e@nixpkgs.nixlore.dev>
In-Reply-To: <452256@nixpkgs.nixlore.dev>
References: <452256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452256/commits/46fb80befa6e4192dbc42ca2b71fd16c9aec412f
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sglauncher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sg/sglauncher/package.nix b/pkgs/by-name/sg/sglauncher/package.nix
index 363cbbd1e0ec..5a25a1aaddf5 100644
--- a/pkgs/by-name/sg/sglauncher/package.nix
+++ b/pkgs/by-name/sg/sglauncher/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ pkgs.gtk3 ];
 
   buildPhase = ''
-    cd ./src
+    cd src
     ${pkgs.gnumake}/bin/make sglauncher SHELL=${pkgs.bash}/bin/bash
   '';
   installPhase = ''
