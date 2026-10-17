From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] liberation-sans-narrow: remove unused fonttools dependency
Date: Sat, 17 Oct 2026 13:42:53 +0000
Message-ID: <575266.patch.430f892ab3a8@nixpkgs.nixlore.dev>
In-Reply-To: <575266@nixpkgs.nixlore.dev>
References: <575266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575266/commits/430f892ab3a81471477b9cb172520a70d77067a8
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liberation-sans-narrow/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/liberation-sans-narrow/package.nix b/pkgs/by-name/li/liberation-sans-narrow/package.nix
index 624a2f967f4a..df0a8e8f080c 100644
--- a/pkgs/by-name/li/liberation-sans-narrow/package.nix
+++ b/pkgs/by-name/li/liberation-sans-narrow/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   fontforge,
-  python3Packages,
   python3,
 }:
 
@@ -20,7 +19,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     fontforge
-    python3Packages.fonttools
     python3
   ];
 
