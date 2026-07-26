From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2026.1.0-unstable-2026-07-14 -> 2026.1.0-unstable-2026-07-24
Date: Sun, 26 Jul 2026 11:09:07 +0000
Message-ID: <545914.patch.41e1d2f7de6b@nixpkgs.nixlore.dev>
In-Reply-To: <545914@nixpkgs.nixlore.dev>
References: <545914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545914/commits/41e1d2f7de6ba6bc544df4e645685c0dc1c6abd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index bff7a9cac5ea..b0cd06fb9f99 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2026.1.0-unstable-2026-07-14";
+  version = "2026.1.0-unstable-2026-07-24";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "b4cfbcaa30e662d7543687da9fd9eb210b38fe36";
-    hash = "sha256-u0+yMWAHTfK+fa7jOx7Qqgo6lrkrYhNQe3pIXpAlLBE=";
+    rev = "f009bb52cab7bf3884b8a9b3a326aa9ce84d6299";
+    hash = "sha256-tC04TjDa35MUPV23/A6tstTS1l5148end4Yrv0RN9qg=";
   };
 
   aruco = callPackage ./aruco.nix { };
