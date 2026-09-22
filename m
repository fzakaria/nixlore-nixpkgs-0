From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slepc4py: 3.25.1 -> 3.25.2
Date: Tue, 22 Sep 2026 00:58:01 +0000
Message-ID: <565686.patch.04228b50fd00@nixpkgs.nixlore.dev>
In-Reply-To: <565686@nixpkgs.nixlore.dev>
References: <565686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565686/commits/04228b50fd0067b409d72908a814cf1cbec74315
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
