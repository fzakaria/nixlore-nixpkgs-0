From: "ede1998" <online@erik-hennig.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kgeotag: 1.8.0-unstable-2025-07-25 -> 1.8.0-unstable-2025-11-01
Date: Wed, 29 Oct 2025 20:56:20 +0000
Message-ID: <456815.patch.13e06e2728e0@nixpkgs.nixlore.dev>
In-Reply-To: <456815@nixpkgs.nixlore.dev>
References: <456815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456815/commits/13e06e2728e0221d0218df1e29804a88f0fb1106
X-GitHub-Login: ede1998
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a crash on startup because of missing `kgeotagui.rc`.
---
 pkgs/by-name/kg/kgeotag/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kg/kgeotag/package.nix b/pkgs/by-name/kg/kgeotag/package.nix
index 9e29ba873586..ea6950ce7983 100644
--- a/pkgs/by-name/kg/kgeotag/package.nix
+++ b/pkgs/by-name/kg/kgeotag/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation {
   pname = "kgeotag";
-  version = "1.8.0-unstable-2025-07-25";
+  version = "1.8.0-unstable-2025-11-01";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     repo = "kgeotag";
     owner = "graphics";
-    rev = "b2b140e8f72ab37bad3729bea527203324d12131";
-    hash = "sha256-jUcKm4IPQt2JiZUmIjMJ9EG0kDjzoPGjzBPMHZ6j9lM=";
+    rev = "879418eb57e96beb5be3e3a69d0bab2b666b7c7f";
+    hash = "sha256-RFC8UMrURn2vsTRjPFyLNlsep/PWRadkRkS7aFtTlKE=";
   };
 
   nativeBuildInputs = [
