From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2026.1.0-unstable-2026-09-21 -> 2026.1.0-unstable-2026-11-15
Date: Sat, 31 Oct 2026 02:06:24 +0000
Message-ID: <581228.patch.54fd95385b33@nixpkgs.nixlore.dev>
In-Reply-To: <581228@nixpkgs.nixlore.dev>
References: <581228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581228/commits/54fd95385b337aad3dd76555c23b91fa01de2bf4
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

submodules are cloned recursively to support the new smoothtrack-usb feature.
---
 pkgs/by-name/op/opentrack/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index 3778dd34e441..9ccb179e9d03 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -29,13 +29,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2026.1.0-unstable-2026-09-21";
+  version = "2026.1.0-unstable-2026-10-30";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "043bfc1be415962151217709a101422404ea36a6";
-    hash = "sha256-VS6Kt5EA+TNoQ/NzVFHMoBhOoopDZafZ3MqaJQyI3MU=";
+    rev = "5a3e7fee049d299b857f2100b92c6a68c97f6d9a";
+    hash = "sha256-EkXA/5uO5Q/L90LM2C95IUjtWDOpMdtQ0N2C7PByHrI=";
+    fetchSubmodules = true;
   };
 
   aruco = callPackage ./aruco.nix { };
