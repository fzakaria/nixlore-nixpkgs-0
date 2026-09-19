From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slepc: 3.25.1 -> 3.25.2
Date: Sat, 19 Sep 2026 06:05:14 +0000
Message-ID: <564795.patch.096ed3b941f4@nixpkgs.nixlore.dev>
In-Reply-To: <564795@nixpkgs.nixlore.dev>
References: <564795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564795/commits/096ed3b941f48165ed6bc3ca17f622a52b1b560b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slepc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slepc/package.nix b/pkgs/by-name/sl/slepc/package.nix
index 5643d8620af6..84aa9476940f 100644
--- a/pkgs/by-name/sl/slepc/package.nix
+++ b/pkgs/by-name/sl/slepc/package.nix
@@ -21,13 +21,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "slepc";
-  version = "3.25.1";
+  version = "3.25.2";
 
   src = fetchFromGitLab {
     owner = "slepc";
     repo = "slepc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CLZ3l9H41MrXa4IEkiiGS7VSs3ASNk5/DnLMmJ7NY5U=";
+    hash = "sha256-iy64UXRoSD73ScC8L9NJPS5w5eOVhE4l1T4p1PrqX5w=";
   };
 
   postPatch = ''
