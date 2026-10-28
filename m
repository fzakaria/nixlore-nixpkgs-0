From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmus: 2.12.0 -> 2.13.0
Date: Wed, 28 Oct 2026 18:39:01 +0000
Message-ID: <580184.patch.2fe9c2476126@nixpkgs.nixlore.dev>
In-Reply-To: <580184@nixpkgs.nixlore.dev>
References: <580184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580184/commits/2fe9c2476126df264aa56bbe77e93c431b090b65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cm/cmus/package.nix b/pkgs/by-name/cm/cmus/package.nix
index ab1d92cca55f..33c8579084d1 100644
--- a/pkgs/by-name/cm/cmus/package.nix
+++ b/pkgs/by-name/cm/cmus/package.nix
@@ -129,13 +129,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cmus";
-  version = "2.12.0";
+  version = "2.13.0";
 
   src = fetchFromGitHub {
     owner = "cmus";
     repo = "cmus";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-8hgibGtkiwzenMI9YImIApRmw2EzTwE6RhglALpUkp4=";
+    hash = "sha256-Ht6Vb7qHEPojeDMRFvZanGPUNxNU9jHR7IxAXVnmXPo=";
   };
 
   nativeBuildInputs = [ pkg-config ];
