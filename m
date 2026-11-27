From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eduke32: 0-unstable-2026-08-07 -> 0-unstable-2026-11-26
Date: Fri, 27 Nov 2026 07:20:09 +0000
Message-ID: <593995.patch.fea9ae457f95@nixpkgs.nixlore.dev>
In-Reply-To: <593995@nixpkgs.nixlore.dev>
References: <593995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593995/commits/fea9ae457f95307cec48717b049a2b1d38195ab4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduke32/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/eduke32/package.nix b/pkgs/by-name/ed/eduke32/package.nix
index 5cf0753a8c4e..64fd056fff3d 100644
--- a/pkgs/by-name/ed/eduke32/package.nix
+++ b/pkgs/by-name/ed/eduke32/package.nix
@@ -27,14 +27,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "eduke32";
-  version = "0-unstable-2026-08-07";
+  version = "0-unstable-2026-11-26";
 
   src = fetchFromGitLab {
     domain = "voidpoint.io";
     owner = "terminx";
     repo = "eduke32";
-    rev = "ec5824db81817866f70da326d3811bb0f52b3517";
-    hash = "sha256-My0U18snVk18JdV4X9ADebpq0t70k7BaHq5q9Cj4XkE=";
+    rev = "0baaeaab4d4169e6842a45002298b4458aff49a0";
+    hash = "sha256-oy/kGIXkVw6II/RMy+P79dw75iAevCggaTojgqQp36o=";
     deepClone = true;
     leaveDotGit = true;
     postFetch = ''
