From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpredict-unstable: 2.2.1-unstable-2025-09-20 -> 2.5.1-unstable-2026-04-09
Date: Tue, 30 Dec 2025 11:16:33 +0000
Message-ID: <475281.patch.d76a83908c82@nixpkgs.nixlore.dev>
In-Reply-To: <475281@nixpkgs.nixlore.dev>
References: <475281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475281/commits/d76a83908c82f69019c97b285ae8ae1863b86ce0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpredict-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpredict-unstable/package.nix b/pkgs/by-name/gp/gpredict-unstable/package.nix
index c5aee98340e0..8d42318d36d8 100644
--- a/pkgs/by-name/gp/gpredict-unstable/package.nix
+++ b/pkgs/by-name/gp/gpredict-unstable/package.nix
@@ -10,13 +10,13 @@
   goocanvas_2 = goocanvas_3;
 }).overrideAttrs
   (finalAttrs: {
-    version = "2.2.1-unstable-2025-09-20";
+    version = "2.5.1-unstable-2026-04-09";
 
     src = fetchFromGitHub {
       owner = "csete";
       repo = "gpredict";
-      rev = "34af48e6bfd9647559abb1df4907a65d064fc870";
-      hash = "sha256-G4bS7w/USIzYOa+aYv3YQCbUQolV22Z/7+71GHHSUpk=";
+      rev = "73937f7e9825747d8482884d25c65904b5ff0ef5";
+      hash = "sha256-bPHhAjFOB8RdtnOirywsN2o5LQKqSlNy7j+ftRrfxDs=";
     };
 
     patches = [ ];
