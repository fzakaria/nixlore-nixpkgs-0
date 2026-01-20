From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] littlegptracker: 1.5.0 -> 1.6.0-bacon5
Date: Tue, 20 Jan 2026 20:02:40 +0000
Message-ID: <482055.patch.2f3a3df0cba4@nixpkgs.nixlore.dev>
In-Reply-To: <482055@nixpkgs.nixlore.dev>
References: <482055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482055/commits/2f3a3df0cba4a7e7db4878213a6f4832b4eae577
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/littlegptracker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/littlegptracker/package.nix b/pkgs/by-name/li/littlegptracker/package.nix
index 885772e4d402..7c2948c0d5b3 100644
--- a/pkgs/by-name/li/littlegptracker/package.nix
+++ b/pkgs/by-name/li/littlegptracker/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "littlegptracker";
-  version = "1.5.0";
+  version = "1.6.0-bacon5";
 
   src = fetchFromGitHub {
     owner = "djdiskmachine";
     repo = "littlegptracker";
     tag = finalAttrs.version;
-    hash = "sha256-SidrFsqAn0JQqthEoYA9H0RdF6jeCeP2Pe+UpAbbL48=";
+    hash = "sha256-RvowzNunu5J+8IBUGi1bSL9QWChAXUcRfpGY6+iUjR8=";
   };
 
   nativeBuildInputs = [
