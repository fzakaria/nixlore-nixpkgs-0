From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neil: 0.3.68 -> 0.3.69
Date: Wed, 17 Dec 2025 01:53:32 +0000
Message-ID: <471531.patch.1dd4db799e87@nixpkgs.nixlore.dev>
In-Reply-To: <471531@nixpkgs.nixlore.dev>
References: <471531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471531/commits/1dd4db799e8726ef1d1df48785122699bc99d3b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neil/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/neil/package.nix b/pkgs/by-name/ne/neil/package.nix
index 59b73e74564e..17b6d0571b98 100644
--- a/pkgs/by-name/ne/neil/package.nix
+++ b/pkgs/by-name/ne/neil/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "neil";
-  version = "0.3.68";
+  version = "0.3.69";
 
   src = fetchFromGitHub {
     owner = "babashka";
     repo = "neil";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-ulqVrFsuYvRKxASHI6AqnHkKKdmDVgtivsRIscivcXw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NRuWRZRh93lQjfi3C+gliixZYAZ/JZRMZJbcPv29YFI=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
