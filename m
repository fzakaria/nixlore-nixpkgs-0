From: "ppom" <38916722+ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peertube: 8.1.5 -> 8.1.8
Date: Mon, 08 Jun 2026 21:02:27 +0000
Message-ID: <529661.patch.e0e0bed0f5a1@nixpkgs.nixlore.dev>
In-Reply-To: <529661@nixpkgs.nixlore.dev>
References: <529661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529661/commits/e0e0bed0f5a1c1b76c19f2eac2e38fcd57c6b46b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Important security fix

(cherry picked from commit 9b6d76a89fb81efeda685f892992519e562323de)
---
 pkgs/by-name/pe/peertube/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/peertube/package.nix b/pkgs/by-name/pe/peertube/package.nix
index eb1285cc4242..dcc6bac700ac 100644
--- a/pkgs/by-name/pe/peertube/package.nix
+++ b/pkgs/by-name/pe/peertube/package.nix
@@ -21,13 +21,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "peertube";
-  version = "8.1.5";
+  version = "8.1.8";
 
   src = fetchFromGitHub {
     owner = "Chocobozzz";
     repo = "PeerTube";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vLKjTn8tdHb/DUHj/w3ovXmRNzD8CMSKCaPleW+i7Tc=";
+    hash = "sha256-Ei7MgEyHDJyLXnjI8mT7S7pLno+pTmFWZHc6oEZaTcM=";
   };
 
   outputs = [
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-gvjk4OmKR6W/nllUCSaiX/lVXJSac9r04xr7fNiBftI=";
+    hash = "sha256-fQ0FyBPZ3v3lCSoWYz1ccbOSrfgnzwQvOyE7Dp3ZGRY=";
   };
 
   nativeBuildInputs = [
