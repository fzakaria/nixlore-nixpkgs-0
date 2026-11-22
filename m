From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fatrace: 0.19.1 -> 0.20.0
Date: Sun, 22 Nov 2026 15:00:06 +0000
Message-ID: <591758.patch.4b23bce51416@nixpkgs.nixlore.dev>
In-Reply-To: <591758@nixpkgs.nixlore.dev>
References: <591758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591758/commits/4b23bce51416e8a25e2401fd3227162e091d0b8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fatrace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fatrace/package.nix b/pkgs/by-name/fa/fatrace/package.nix
index 0972b478c41b..fce7529bfb62 100644
--- a/pkgs/by-name/fa/fatrace/package.nix
+++ b/pkgs/by-name/fa/fatrace/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fatrace";
-  version = "0.19.1";
+  version = "0.20.0";
 
   src = fetchFromGitHub {
     owner = "martinpitt";
     repo = "fatrace";
     rev = finalAttrs.version;
-    sha256 = "sha256-ncLmO7DwkB2nC4K/40ctwRheVVSPDK+zfcGJZvYyuVI=";
+    sha256 = "sha256-1RUx8hKG27A4TPs6QgFGN2VYo00Xo2JYu0N9tLUJVuY=";
   };
 
   buildInputs = [
