From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ckbcomp: 1.242 -> 1.249
Date: Sun, 16 Aug 2026 21:38:12 +0000
Message-ID: <553452.patch.7e48323d1acf@nixpkgs.nixlore.dev>
In-Reply-To: <553452@nixpkgs.nixlore.dev>
References: <553452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553452/commits/7e48323d1acf61aaaccde2b5edb8e2ec201f23cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ck/ckbcomp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ck/ckbcomp/package.nix b/pkgs/by-name/ck/ckbcomp/package.nix
index 124e3dff2dca..84bc4f3c42ae 100644
--- a/pkgs/by-name/ck/ckbcomp/package.nix
+++ b/pkgs/by-name/ck/ckbcomp/package.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ckbcomp";
-  version = "1.242";
+  version = "1.249";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "installer-team";
     repo = "console-setup";
     rev = finalAttrs.version;
-    sha256 = "sha256-5PV1Mbg7ZGQsotwnBVz8DI77Y8ULCnoTANqBLlP3YrE=";
+    sha256 = "sha256-ikRL93IOtUQF6YhrgojGwCNKFl6iN31GRTlne7527ng=";
   };
 
   buildInputs = [ perl ];
