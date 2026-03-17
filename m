From: "Preston Corless" <pgattic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update rgbds version to 1.0.1
Date: Tue, 17 Mar 2026 17:42:24 +0000
Message-ID: <500773.patch.3009b173c25f@nixpkgs.nixlore.dev>
In-Reply-To: <500773@nixpkgs.nixlore.dev>
References: <500773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500773/commits/3009b173c25ff78f0e8bf3c1ed1a0cf8d60df9ab
X-GitHub-Login: pgattic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rg/rgbds/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rg/rgbds/package.nix b/pkgs/by-name/rg/rgbds/package.nix
index 5a005cb82c9d..ca3087d57958 100644
--- a/pkgs/by-name/rg/rgbds/package.nix
+++ b/pkgs/by-name/rg/rgbds/package.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rgbds";
-  version = "0.9.4";
+  version = "1.0.1";
   src = fetchFromGitHub {
     owner = "gbdev";
     repo = "rgbds";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-PFnU6vWfwvtnB93J+PcxZk000hbHnbe7GR+HCvH26dg=";
+    hash = "sha256-amTlFuk+j4lupBmXt+2A2XNn3CIqKhar+JfpFFhg834=";
   };
   nativeBuildInputs = [
     bison
