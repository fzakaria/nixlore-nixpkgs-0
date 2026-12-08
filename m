From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] internalallthethings: 0-unstable-2025-11-27 -> 0-unstable-2026-12-05
Date: Tue, 08 Dec 2026 13:49:40 +0000
Message-ID: <599252.patch.afcee0cd2f0f@nixpkgs.nixlore.dev>
In-Reply-To: <599252@nixpkgs.nixlore.dev>
References: <599252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599252/commits/afcee0cd2f0f9d8ccda690f951e567d21919425a
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/internalallthethings/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/internalallthethings/package.nix b/pkgs/by-name/in/internalallthethings/package.nix
index 4b080b6d5fd6..e6a5e4f579e1 100644
--- a/pkgs/by-name/in/internalallthethings/package.nix
+++ b/pkgs/by-name/in/internalallthethings/package.nix
@@ -10,13 +10,13 @@ let
 in
 stdenvNoCC.mkDerivation {
   pname = "internalallthethings";
-  version = "0-unstable-2025-11-27";
+  version = "0-unstable-2026-12-05";
 
   src = fetchFromGitHub {
     owner = "swisskyrepo";
     repo = "InternalAllTheThings";
-    rev = "9a97b9d16e5f9834b4ef2276b6cd1b98a0748b6e";
-    hash = "sha256-NaQeRmO1JtKYZyTAhKXovDi7pZ9Zbu7Yi4iHORCU67A=";
+    rev = "67e02bd4242cca5bcd6ec7cf182a5ddb2e152f39";
+    hash = "sha256-q9Lylkki0kMBPN4zMhcrXOChArM682z11R0zRDRbfcY=";
   };
 
   patches = [ ./mkdocs.patch ];
