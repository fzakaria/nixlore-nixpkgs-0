From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vhd2vl: 0-unstable-2022-12-26 -> 0-unstable-2026-02-16
Date: Tue, 12 May 2026 02:00:44 +0000
Message-ID: <519221.patch.d648463b2a1f@nixpkgs.nixlore.dev>
In-Reply-To: <519221@nixpkgs.nixlore.dev>
References: <519221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519221/commits/d648463b2a1ff4d193a340eba2399b0f6ae1db77
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/vh/vhd2vl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vh/vhd2vl/package.nix b/pkgs/by-name/vh/vhd2vl/package.nix
index f4edf6b4291d..9875dd4bb763 100644
--- a/pkgs/by-name/vh/vhd2vl/package.nix
+++ b/pkgs/by-name/vh/vhd2vl/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "vhd2vl";
-  version = "0-unstable-2022-12-26";
+  version = "0-unstable-2026-02-16";
 
   src = fetchFromGitHub {
     owner = "ldoolitt";
     repo = "vhd2vl";
-    rev = "869d442987dff6b9730bc90563ede89c1abfd28f";
-    sha256 = "sha256-Hz2XkT5m4ri5wVR2ciL9Gx73zr+RdW5snjWnUg300c8=";
+    rev = "a6ed1b45ce88bf978f18e8f6fc419e853a6676b4";
+    sha256 = "sha256-lFPGstQd7u5crEJz6bFbbMTmNoZgRFuHb3HVCDnzDYk=";
   };
 
   nativeBuildInputs = [
