From: "Edoardo Piscitelli" <haxagd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] throttled: update to latest upstream
Date: Tue, 21 Jul 2026 22:52:02 +0000
Message-ID: <544364.patch.730185276dde@nixpkgs.nixlore.dev>
In-Reply-To: <544364@nixpkgs.nixlore.dev>
References: <544364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544364/commits/730185276dde2edc821989cab5211c4679776c83
X-GitHub-Login: crispdark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/throttled/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/throttled/package.nix b/pkgs/by-name/th/throttled/package.nix
index 4d8736e28d0c..8473e2027248 100644
--- a/pkgs/by-name/th/throttled/package.nix
+++ b/pkgs/by-name/th/throttled/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "throttled";
-  version = "0.11";
+  version = "unstable-2026-07-22";
 
   src = fetchFromGitHub {
     owner = "erpalma";
     repo = "throttled";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-+3ktDkr5hvOfHcch4+mjgJqcuw24UgWTkJqTyDQumyk=";
+    rev = "c8ec0470697b81426a6e96f15e0c55d5757afcc8";
+    hash = "sha256-Kku6AtwNzyp99GD3PyGhNATPp0tNuQ+lPoTrf/B0gBg=";
   };
 
   nativeBuildInputs = [
@@ -28,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   pythonPath = with python3Packages; [
     configparser
     dbus-python
+    dbus-next
     pygobject3
   ];
 
