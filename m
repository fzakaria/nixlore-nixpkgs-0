From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libansilove: 1.4.3 -> 1.4.7
Date: Tue, 03 Nov 2026 08:04:07 +0000
Message-ID: <582578.patch.7b109ec429dc@nixpkgs.nixlore.dev>
In-Reply-To: <582578@nixpkgs.nixlore.dev>
References: <582578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582578/commits/7b109ec429dce468e6a1bbf3c33d7f85ca355ddb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libansilove/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libansilove/package.nix b/pkgs/by-name/li/libansilove/package.nix
index 98520e0accf7..bcbf18a8fa87 100644
--- a/pkgs/by-name/li/libansilove/package.nix
+++ b/pkgs/by-name/li/libansilove/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libansilove";
-  version = "1.4.3";
+  version = "1.4.7";
 
   src = fetchFromGitHub {
     owner = "ansilove";
     repo = "libansilove";
     tag = finalAttrs.version;
-    hash = "sha256-UcpUrYZKZqCeq0+SxTFsgVogQms7yEI2ced9wRj1iMY=";
+    hash = "sha256-eQP4tJ7cHnSP0TI0KZXzobo5Hb5wCUms15ViM6ys6wg=";
   };
 
   nativeBuildInputs = [
