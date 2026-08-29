From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paper-mono: 0.300 -> 0.320
Date: Sat, 29 Aug 2026 02:07:59 +0000
Message-ID: <557584.patch.5927b53faee5@nixpkgs.nixlore.dev>
In-Reply-To: <557584@nixpkgs.nixlore.dev>
References: <557584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557584/commits/5927b53faee5b9e03edfe25b865bacec53b9a445
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paper-mono/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paper-mono/package.nix b/pkgs/by-name/pa/paper-mono/package.nix
index 424bc24446da..ad519e0cca81 100644
--- a/pkgs/by-name/pa/paper-mono/package.nix
+++ b/pkgs/by-name/pa/paper-mono/package.nix
@@ -7,7 +7,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "paper-mono";
-  version = "0.300";
+  version = "0.320";
   __structuredAttrs = true;
 
   outputs = [
@@ -17,7 +17,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchzip {
     url = "https://github.com/paper-design/paper-mono/releases/download/v${finalAttrs.version}/paper-mono-v${finalAttrs.version}.zip";
-    hash = "sha256-coWJoVnVrzap8iG5UV84UVQOSDQzgF+a9G5/pn8nD6A=";
+    hash = "sha256-IF5CxmXgkf9xNjOID3BgBInRAOoyOrpPa0FhrkSAqe8=";
   };
 
   strictDeps = true;
