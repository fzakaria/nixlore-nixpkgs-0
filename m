From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsshub: 2026.11.27-8770.gea99cee -> 2026.12.7-8827.gfddcef3
Date: Mon, 07 Dec 2026 14:04:50 +0000
Message-ID: <598775.patch.613b391f4d55@nixpkgs.nixlore.dev>
In-Reply-To: <598775@nixpkgs.nixlore.dev>
References: <598775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598775/commits/613b391f4d55588a49f69c7ab35ada36dd7f0b62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsshub/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
index fc1b30395aed..d19c1e3b46c5 100644
--- a/pkgs/by-name/rs/rsshub/package.nix
+++ b/pkgs/by-name/rs/rsshub/package.nix
@@ -12,13 +12,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "rsshub";
-  version = "2026.11.27-8770.gea99cee";
+  version = "2026.12.7-8827.gfddcef3";
 
   src = fetchFromGitHub {
     owner = "DIYgod";
     repo = "RSSHub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MP9qm1XtYaZ1ecC7QvGWLhbp/JHtCSfEKrgSfW+7vQI=";
+    hash = "sha256-CJg2Pyah3PY6bMMC9K2aNQFC6Ej5gkaXb8kWHs5GO9E=";
   };
 
   patches = [
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 5;
-    hash = "sha256-2o6hP9il5q8ngjP+W6r1ES59Xo3W2P1HIcXbt6uGhuU=";
+    hash = "sha256-VJVJlgdKWvXey/vIpi0NSBHcFkfj1fF93rDFDPyED08=";
     pnpm = pnpm_12;
   };
 
