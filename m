From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x16-rom: 48 -> 49
Date: Tue, 03 Feb 2026 11:16:09 +0000
Message-ID: <486533.patch.a07ad189e4af@nixpkgs.nixlore.dev>
In-Reply-To: <486533@nixpkgs.nixlore.dev>
References: <486533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486533/commits/a07ad189e4af02765b010d9febed11fff48091d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x1/x16/rom.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/x1/x16/rom.nix b/pkgs/by-name/x1/x16/rom.nix
index 2738c0378e4b..3bb195f19a3a 100644
--- a/pkgs/by-name/x1/x16/rom.nix
+++ b/pkgs/by-name/x1/x16/rom.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "x16-rom";
-  version = "48";
+  version = "49";
 
   src = fetchFromGitHub {
     owner = "X16Community";
     repo = "x16-rom";
     rev = "r${finalAttrs.version}";
-    hash = "sha256-MXt839wpPdGVFgf1CAqfmWEP2Ws+5uUFOI14vAdUTvk=";
+    hash = "sha256-GckKYgAa9pCsxzrsK3Ke8smQdCAT7bbQnW/sLGBIRNI=";
   };
 
   nativeBuildInputs = [
