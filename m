From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libucl: 0.9.4 -> 0.10.0
Date: Sat, 31 Oct 2026 15:35:51 +0000
Message-ID: <581440.patch.bf560b678cf9@nixpkgs.nixlore.dev>
In-Reply-To: <581440@nixpkgs.nixlore.dev>
References: <581440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581440/commits/bf560b678cf9aeaa03622f5386990bfe73a6f2b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libucl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libucl/package.nix b/pkgs/by-name/li/libucl/package.nix
index c8986a9b59c3..3ff3c77d4d25 100644
--- a/pkgs/by-name/li/libucl/package.nix
+++ b/pkgs/by-name/li/libucl/package.nix
@@ -28,13 +28,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libucl";
-  version = "0.9.4";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "vstakhov";
     repo = "libucl";
     rev = finalAttrs.version;
-    sha256 = "sha256-m6VRtFNKm6+T7pPP2u3avMkVTmye4CM6Z7wjhddVMZE=";
+    sha256 = "sha256-Y46z3dlcu4gHDqs+Fi5QfC58j6ImmMKZkW19v3/yGwc=";
   };
 
   nativeBuildInputs = [
