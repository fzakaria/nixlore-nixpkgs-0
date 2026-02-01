From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] a4: 0.2.3 -> 2.0
Date: Sun, 01 Feb 2026 17:27:53 +0000
Message-ID: <485977.patch.dcd844cdc89d@nixpkgs.nixlore.dev>
In-Reply-To: <485977@nixpkgs.nixlore.dev>
References: <485977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485977/commits/dcd844cdc89d9c10e7606efca327e298ff7195da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/a4/a4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/a4/a4/package.nix b/pkgs/by-name/a4/a4/package.nix
index c18e7d3c4720..44fb6db2832b 100644
--- a/pkgs/by-name/a4/a4/package.nix
+++ b/pkgs/by-name/a4/a4/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "a4";
-  version = "0.2.3";
+  version = "2.0";
 
   src = fetchFromGitHub {
     owner = "rpmohn";
     repo = "a4";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AX5psz9+bLdFFeDR55TIrAWDAkhDygw6289OgIfOJTg=";
+    hash = "sha256-WehME2z/Fm4DOrEUj8+XTOnm2MrplZIeOXSubSN223w=";
   };
 
   buildInputs = [
