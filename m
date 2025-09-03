From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmtools: 0.1-unstable-2025-04-05 -> 0.1-unstable-2025-08-20
Date: Wed, 03 Sep 2025 23:00:41 +0000
Message-ID: <440010.patch.1ad80189f38a@nixpkgs.nixlore.dev>
In-Reply-To: <440010@nixpkgs.nixlore.dev>
References: <440010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440010/commits/1ad80189f38a56d296731fe88649e065fbade4be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmtools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmtools/package.nix b/pkgs/by-name/vg/vgmtools/package.nix
index 787a17f71af9..f71bec903e13 100644
--- a/pkgs/by-name/vg/vgmtools/package.nix
+++ b/pkgs/by-name/vg/vgmtools/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmtools";
-  version = "0.1-unstable-2025-04-05";
+  version = "0.1-unstable-2025-08-20";
 
   src = fetchFromGitHub {
     owner = "vgmrips";
     repo = "vgmtools";
-    rev = "cd9fb6c0693b28ea2c18511aa6416637bc5c91f6";
-    hash = "sha256-mdHGK2hru7F66lHQtEMpvys8ZzMQMGyzxvPj625bvn8=";
+    rev = "7e071f9fff11031e6bbe3ccc73d180be08727804";
+    hash = "sha256-GTdMLDGVAeV4aIrnKYc/NE1FVU5DS1TspeTcx4qwUQA=";
   };
 
   nativeBuildInputs = [
