From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.amdsmi: 7.2.0 -> 7.2.1
Date: Mon, 30 Mar 2026 04:39:11 +0000
Message-ID: <504887.patch.8c02e433a0e4@nixpkgs.nixlore.dev>
In-Reply-To: <504887@nixpkgs.nixlore.dev>
References: <504887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504887/commits/8c02e433a0e40f6d812f4ccc59022d98f94356ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/amdsmi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/amdsmi/default.nix b/pkgs/development/rocm-modules/amdsmi/default.nix
index ccd7e4d5062a..7d46fbbd05d6 100644
--- a/pkgs/development/rocm-modules/amdsmi/default.nix
+++ b/pkgs/development/rocm-modules/amdsmi/default.nix
@@ -21,12 +21,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "amdsmi";
-  version = "7.2.0";
+  version = "7.2.1";
   src = fetchFromGitHub {
     owner = "rocm";
     repo = "amdsmi";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-3V3B9+B3cpg0ebvsmX6wwvKoTIHbXtvbpIQHs4tkeWU=";
+    hash = "sha256-my2bRmNqMh8VJLH/3OQJ/F+GqBpIwMrtrrx4ayA/jO0=";
   };
 
   postPatch = ''
