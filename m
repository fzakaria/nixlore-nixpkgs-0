From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpredict-unstable: 2.2.1-unstable-2024-09-17 -> 2.2.1-unstable-2025-09-20
Date: Sun, 21 Sep 2025 14:21:08 +0000
Message-ID: <444977.patch.afd56aa94e7a@nixpkgs.nixlore.dev>
In-Reply-To: <444977@nixpkgs.nixlore.dev>
References: <444977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444977/commits/afd56aa94e7ab728bf599cc96448fee3a29a863a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpredict-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpredict-unstable/package.nix b/pkgs/by-name/gp/gpredict-unstable/package.nix
index 7d8f43238c06..ece1d7dbf747 100644
--- a/pkgs/by-name/gp/gpredict-unstable/package.nix
+++ b/pkgs/by-name/gp/gpredict-unstable/package.nix
@@ -10,13 +10,13 @@
   goocanvas2 = goocanvas3;
 }).overrideAttrs
   (finalAttrs: {
-    version = "2.2.1-unstable-2024-09-17";
+    version = "2.2.1-unstable-2025-09-20";
 
     src = fetchFromGitHub {
       owner = "csete";
       repo = "gpredict";
-      rev = "91a4a3fb15e7eab0374d1bb7c859d386818b48ee";
-      hash = "sha256-/XCJ+jCSY4o0OLVVY6OGvnmMw6aI/iQOhjyLYWPj7Ec=";
+      rev = "34af48e6bfd9647559abb1df4907a65d064fc870";
+      hash = "sha256-G4bS7w/USIzYOa+aYv3YQCbUQolV22Z/7+71GHHSUpk=";
     };
 
     patches = [ ];
