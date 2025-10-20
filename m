From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ckbcomp: 1.242 -> 1.249
Date: Mon, 20 Oct 2025 00:39:26 +0000
Message-ID: <453662.patch.96b9e7f9f7ce@nixpkgs.nixlore.dev>
In-Reply-To: <453662@nixpkgs.nixlore.dev>
References: <453662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453662/commits/96b9e7f9f7ce9090b977a99566e8de6b38b92095
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ck/ckbcomp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ck/ckbcomp/package.nix b/pkgs/by-name/ck/ckbcomp/package.nix
index 124e3dff2dca..aac15304d2c6 100644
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
+    sha256 = "sha256-cS9pgUSuLec21B2anCZtQbgsP0FR9TPIKAnRlN7MjMc=";
   };
 
   buildInputs = [ perl ];
