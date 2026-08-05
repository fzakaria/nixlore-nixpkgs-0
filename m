From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alp: 1.1.18 -> 1.2.0
Date: Wed, 05 Aug 2026 08:46:06 +0000
Message-ID: <549453.patch.89a44f3f0436@nixpkgs.nixlore.dev>
In-Reply-To: <549453@nixpkgs.nixlore.dev>
References: <549453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549453/commits/89a44f3f0436110751db29720899559846a30039
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 55514d59c10aa6e52238c32502d636499d807f39)
---
 pkgs/by-name/al/alp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alp/package.nix b/pkgs/by-name/al/alp/package.nix
index 12d9abb43802..70820e6de4a7 100644
--- a/pkgs/by-name/al/alp/package.nix
+++ b/pkgs/by-name/al/alp/package.nix
@@ -8,15 +8,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "alp";
-  version = "1.1.18";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "gernotfeichter";
     repo = "alp";
     tag = finalAttrs.version;
-    hash = "sha256-tE8qKNXLKvFcnDULVkJJ/EJyEsvATCk/3YFkZCmpHSo=";
+    hash = "sha256-ITrvSKjRCNwUuFYrK0+D4bmSqEG7/7NPMLMaitxZgKM=";
   };
-  vendorHash = "sha256-AHPVhtm6La7HWuxJfpxTsS5wFTUZUJoVyebLGYhNKTg=";
+  vendorHash = "sha256-JTm40N0x5ucLbmS6fEsrGUNJy5rqjPUSOU+CXzAcGEw=";
 
   sourceRoot = "${finalAttrs.src.name}/linux";
 
