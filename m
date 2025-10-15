From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brlaser: Cleanup
Date: Wed, 15 Oct 2025 06:20:02 +0000
Message-ID: <452173.patch.65f4d7070642@nixpkgs.nixlore.dev>
In-Reply-To: <452173@nixpkgs.nixlore.dev>
References: <452173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452173/commits/65f4d7070642a888c7903a803290fa493df86486
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brlaser/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/br/brlaser/package.nix b/pkgs/by-name/br/brlaser/package.nix
index 02e9a170e90c..e3e42d050cee 100644
--- a/pkgs/by-name/br/brlaser/package.nix
+++ b/pkgs/by-name/br/brlaser/package.nix
@@ -29,8 +29,6 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    # NOTE: this can be removed once version 6.2.8 is released
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
     "-DCUPS_SERVER_BIN=lib/cups"
     "-DCUPS_DATA_DIR=share/cups"
   ];
