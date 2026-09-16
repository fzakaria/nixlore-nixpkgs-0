From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niftyreg: 2.0.0 -> 2.1.1
Date: Wed, 16 Sep 2026 13:48:46 +0000
Message-ID: <563902.patch.a9fc36c3625f@nixpkgs.nixlore.dev>
In-Reply-To: <563902@nixpkgs.nixlore.dev>
References: <563902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563902/commits/a9fc36c3625f2a02261bb1a14875e2c4a47c4855
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niftyreg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/niftyreg/package.nix b/pkgs/by-name/ni/niftyreg/package.nix
index 76cc9f61de7a..d4bc27630f67 100644
--- a/pkgs/by-name/ni/niftyreg/package.nix
+++ b/pkgs/by-name/ni/niftyreg/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "niftyreg";
-  version = "2.0.0";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "KCL-BMEIS";
     repo = "niftyreg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BtAbcxqvZ5Kt2UMqtnx0aQg73ligQNTktKZjoa+GXvk=";
+    hash = "sha256-DxbX/2/sSK/dNza8eSf1ITrOYBmRpMmFJ3/nmgbuNY8=";
   };
 
   postPatch = ''
