From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2026.1.0-unstable-2026-07-24 -> 2026.1.0-unstable-2026-09-21
Date: Sat, 22 Aug 2026 10:04:44 +0000
Message-ID: <555347.patch.784842eb7545@nixpkgs.nixlore.dev>
In-Reply-To: <555347@nixpkgs.nixlore.dev>
References: <555347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555347/commits/784842eb75453dff177f419856b5da601848e1bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index b0cd06fb9f99..3778dd34e441 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2026.1.0-unstable-2026-07-24";
+  version = "2026.1.0-unstable-2026-09-21";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "f009bb52cab7bf3884b8a9b3a326aa9ce84d6299";
-    hash = "sha256-tC04TjDa35MUPV23/A6tstTS1l5148end4Yrv0RN9qg=";
+    rev = "043bfc1be415962151217709a101422404ea36a6";
+    hash = "sha256-VS6Kt5EA+TNoQ/NzVFHMoBhOoopDZafZ3MqaJQyI3MU=";
   };
 
   aruco = callPackage ./aruco.nix { };
