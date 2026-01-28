From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] owi: 0.2-unstable-2026-01-21 -> 0.2-unstable-2026-01-26
Date: Wed, 28 Jan 2026 01:13:52 +0000
Message-ID: <484598.patch.d6102f033ff6@nixpkgs.nixlore.dev>
In-Reply-To: <484598@nixpkgs.nixlore.dev>
References: <484598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484598/commits/d6102f033ff647e3b87d5b2d5bc54947ccbf5eb4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required to successfully build after the smtml bump

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ow/owi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
index c18ef8908d1d..ad12f077ba8b 100644
--- a/pkgs/by-name/ow/owi/package.nix
+++ b/pkgs/by-name/ow/owi/package.nix
@@ -15,14 +15,14 @@ let
 in
 ocamlPackages.buildDunePackage {
   pname = "owi";
-  version = "0.2-unstable-2026-01-21";
+  version = "0.2-unstable-2026-01-26";
 
   src = fetchFromGitHub {
     owner = "ocamlpro";
     repo = "owi";
-    rev = "66e4d2ddaa03ee441dc6156b681ad832522ff2cf";
+    rev = "a757ce0dd8ec6b60de019da794c13756b5795aa5";
     fetchSubmodules = true;
-    hash = "sha256-KTeCDI67BGkoDBBeBG96BJrvO9kPX+Vztgk1S1PoyIM=";
+    hash = "sha256-D5+vo4MDpku5Z2QqAmulwa49h+Enze2TtVW47AHNLBc=";
   };
 
   nativeBuildInputs = with ocamlPackages; [
