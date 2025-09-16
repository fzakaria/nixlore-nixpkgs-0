From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simpleTpmPk11: 0.06 -> 0.07
Date: Tue, 16 Sep 2025 00:56:32 +0000
Message-ID: <443305.patch.cc8a5ddfd3fe@nixpkgs.nixlore.dev>
In-Reply-To: <443305@nixpkgs.nixlore.dev>
References: <443305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443305/commits/cc8a5ddfd3fe90dd95d5794124bb4918f8da2d4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simpleTpmPk11/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simpleTpmPk11/package.nix b/pkgs/by-name/si/simpleTpmPk11/package.nix
index e963955a255f..263df9fe399f 100644
--- a/pkgs/by-name/si/simpleTpmPk11/package.nix
+++ b/pkgs/by-name/si/simpleTpmPk11/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "simple-tpm-pk11";
-  version = "0.06";
+  version = "0.07";
 
   src = fetchFromGitHub {
     owner = "ThomasHabets";
     repo = "simple-tpm-pk11";
     rev = version;
-    sha256 = "0vpbaklr4r1a2am0pqcm6m41ph22mkcrq33y8ab5h8qkhkvhd6a6";
+    sha256 = "sha256-wJ0U4ZNg60+XJTSAMs9gaMTWVePE5dfv5cZWDqwnSlY=";
   };
 
   nativeBuildInputs = [
