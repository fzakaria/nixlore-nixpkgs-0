From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcdada: 0.6.1 -> 0.6.4
Date: Mon, 01 Jun 2026 00:44:25 +0000
Message-ID: <526566.patch.c682ad3da531@nixpkgs.nixlore.dev>
In-Reply-To: <526566@nixpkgs.nixlore.dev>
References: <526566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526566/commits/c682ad3da53172d501ea47baebd4671c55063921
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcdada/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcdada/package.nix b/pkgs/by-name/li/libcdada/package.nix
index 4031d35844c5..a9b01e438d20 100644
--- a/pkgs/by-name/li/libcdada/package.nix
+++ b/pkgs/by-name/li/libcdada/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcdada";
-  version = "0.6.1";
+  version = "0.6.4";
 
   src = fetchFromGitHub {
     owner = "msune";
     repo = "libcdada";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-x//22FvgxIGL9H2whMAVCTyI9gAjlMWkEmpOAcoeOgE=";
+    hash = "sha256-z4Nr0jE+nuBmLirbHnC98GlXV0n9j09ps7uWgOLN9nM=";
   };
 
   nativeBuildInputs = [
