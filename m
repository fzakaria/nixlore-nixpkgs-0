From: "Jeremy Stucki" <dev@jeremystucki.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftformat: 0.59.1 -> 0.60.0
Date: Thu, 05 Mar 2026 13:36:26 +0000
Message-ID: <496894.patch.e9e4047603e0@nixpkgs.nixlore.dev>
In-Reply-To: <496894@nixpkgs.nixlore.dev>
References: <496894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496894/commits/e9e4047603e0f049c282545e7a7ed22e008b6838
X-GitHub-Login: jeremystucki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swiftformat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swiftformat/package.nix b/pkgs/by-name/sw/swiftformat/package.nix
index de054e1388c6..fe613f28770a 100644
--- a/pkgs/by-name/sw/swiftformat/package.nix
+++ b/pkgs/by-name/sw/swiftformat/package.nix
@@ -12,13 +12,13 @@
 
 swift.stdenv.mkDerivation rec {
   pname = "swiftformat";
-  version = "0.59.1";
+  version = "0.60.0";
 
   src = fetchFromGitHub {
     owner = "nicklockwood";
     repo = "SwiftFormat";
     rev = version;
-    sha256 = "sha256-QOrDpLen1aRPtRmUcAIormM0XADyHZFuE9ls/LdjPzs=";
+    sha256 = "sha256-0pC+Iy6wLKe7AuGpK1PZoJWCE0pvoe3+gP3WwTgan5E=";
   };
 
   nativeBuildInputs = [
