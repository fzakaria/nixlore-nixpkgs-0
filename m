From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2026.1.0-unstable-2026-06-18 -> 2026.1.0-unstable-2026-07-07
Date: Wed, 08 Jul 2026 07:53:39 +0000
Message-ID: <539499.patch.807bb3b42d21@nixpkgs.nixlore.dev>
In-Reply-To: <539499@nixpkgs.nixlore.dev>
References: <539499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539499/commits/807bb3b42d21091ef24553b02b8cf6438396f489
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index 82c30a621bb4..46709a2d1fe2 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -23,13 +23,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2026.1.0-unstable-2026-06-18";
+  version = "2026.1.0-unstable-2026-07-07";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "3661aa28bb9489a798d9c42eb1c0ccf30876c848";
-    hash = "sha256-CClUz8g/fSL+NZzikKZuZx4pZsGhIdH70ax6clSG2xk=";
+    rev = "ca19187c7d67d77b476fc75dae2a7208c5dc520f";
+    hash = "sha256-5ou36QTq9oxlRq0eilc0/F0exwRvzj6xlMVjEsqOjgw=";
   };
 
   aruco = callPackage ./aruco.nix { };
