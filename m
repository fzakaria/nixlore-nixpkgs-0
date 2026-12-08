From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] payloadsallthethings: 2025.1 -> 4.2-unstable-2026-12-05
Date: Tue, 08 Dec 2026 13:41:02 +0000
Message-ID: <599250.patch.403465eec310@nixpkgs.nixlore.dev>
In-Reply-To: <599250@nixpkgs.nixlore.dev>
References: <599250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599250/commits/403465eec3101c35ca86c5df194733473dd49273
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/payloadsallthethings/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/payloadsallthethings/package.nix b/pkgs/by-name/pa/payloadsallthethings/package.nix
index 903a70b55f62..b176e1f5b9d4 100644
--- a/pkgs/by-name/pa/payloadsallthethings/package.nix
+++ b/pkgs/by-name/pa/payloadsallthethings/package.nix
@@ -11,13 +11,13 @@ let
 in
 stdenvNoCC.mkDerivation {
   pname = "payloadsallthethings";
-  version = "2025.1";
+  version = "4.2-unstable-2026-12-05";
 
   src = fetchFromGitHub {
     owner = "swisskyrepo";
     repo = "PayloadsAllTheThings";
-    tag = "4.2";
-    hash = "sha256-LBPlGfmIyzgRhUdAJmPxjDB7D8iRHcSA8Tf5teMnFzA=";
+    rev = "b3b51d7238064826a70892bbc25cd91b971b9765";
+    hash = "sha256-A4R0LJlTRtzUQF6EjlrEvJAz9u+LfXSTPqSTHvHVgYs=";
   };
 
   patches = [ ./mkdocs.patch ];
