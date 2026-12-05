From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keymapper: 5.8.1 -> 5.8.2
Date: Sat, 05 Dec 2026 01:59:01 +0000
Message-ID: <597759.patch.7f4d611cbbc4@nixpkgs.nixlore.dev>
In-Reply-To: <597759@nixpkgs.nixlore.dev>
References: <597759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597759/commits/7f4d611cbbc4d67163cc7b0eb5f6526948526997
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keymapper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keymapper/package.nix b/pkgs/by-name/ke/keymapper/package.nix
index b8512292b729..41449cecc56e 100644
--- a/pkgs/by-name/ke/keymapper/package.nix
+++ b/pkgs/by-name/ke/keymapper/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keymapper";
-  version = "5.8.1";
+  version = "5.8.2";
 
   src = fetchFromGitHub {
     owner = "houmain";
     repo = "keymapper";
     tag = finalAttrs.version;
-    hash = "sha256-h0ckQHtqKnuKGTrucYSpLzUxkVJ6cI+WE+4RP8qYxRk=";
+    hash = "sha256-4dkVoRSlN0A8qd4c2rmnSFGOfsYjZ78Q6+TmoVI2KXc=";
   };
 
   # all the following must be in nativeBuildInputs
