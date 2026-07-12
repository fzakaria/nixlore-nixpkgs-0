From: "EarthGman" <EarthGman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glabels-qt: unstable-2025-12-03 -> unstable-2026-05-24
Date: Sun, 12 Jul 2026 22:32:46 +0000
Message-ID: <541234.patch.48b0c98db4b8@nixpkgs.nixlore.dev>
In-Reply-To: <541234@nixpkgs.nixlore.dev>
References: <541234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541234/commits/48b0c98db4b8c31b4b25ff1f87452f56c01b493b
X-GitHub-Login: EarthGman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glabels-qt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glabels-qt/package.nix b/pkgs/by-name/gl/glabels-qt/package.nix
index da8c47a5c03c..b647aee7ed80 100644
--- a/pkgs/by-name/gl/glabels-qt/package.nix
+++ b/pkgs/by-name/gl/glabels-qt/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "glabels-qt";
-  version = "unstable-2025-12-03";
+  version = "unstable-2026-05-24";
 
   src = fetchFromGitHub {
     owner = "j-evins";
     repo = "glabels-qt";
-    tag = "3.99-master602";
-    hash = "sha256-7MQufoU1GBvmZd8FRn331/PwmwQMuZeuFKQqViRI754=";
+    tag = "3.99-master638";
+    hash = "sha256-oi9WOzt3o+5QpfHeosCnbvDmLirE7jXaQUJ5ADd3LY4=";
   };
 
   nativeBuildInputs = [
