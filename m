From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] velocity: 3.4.0-unstable-2025-12-27 -> 3.4.0-unstable-2026-01-08
Date: Tue, 13 Jan 2026 07:03:46 +0000
Message-ID: <479593.patch.4144a15547c9@nixpkgs.nixlore.dev>
In-Reply-To: <479593@nixpkgs.nixlore.dev>
References: <479593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479593/commits/4144a15547c9dbc6a791f7ea78884131f1333d29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/velocity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/velocity/package.nix b/pkgs/by-name/ve/velocity/package.nix
index 81b345e6bb1b..504fa457e92f 100644
--- a/pkgs/by-name/ve/velocity/package.nix
+++ b/pkgs/by-name/ve/velocity/package.nix
@@ -34,13 +34,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "velocity";
-  version = "3.4.0-unstable-2025-12-27";
+  version = "3.4.0-unstable-2026-01-08";
 
   src = fetchFromGitHub {
     owner = "PaperMC";
     repo = "Velocity";
-    rev = "4bc3f00424380da339dae3be346c0b84f0fbd1c3";
-    hash = "sha256-n7h3WI7xnhowJdYOzuqJKXIYfFBBXNyukagh5NvN/LY=";
+    rev = "372a3b28bd3bbaebf5934b4582dbb2feba70a93e";
+    hash = "sha256-MImId6FLsMEH0ijWOneZYpxah1TVOltWEF9Gmrtledc=";
   };
 
   nativeBuildInputs = [
