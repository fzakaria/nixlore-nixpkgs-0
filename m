From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] showmethekey: 1.21.0 -> 1.22.0
Date: Wed, 02 Dec 2026 14:30:47 +0000
Message-ID: <596633.patch.783052cd23b4@nixpkgs.nixlore.dev>
In-Reply-To: <596633@nixpkgs.nixlore.dev>
References: <596633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596633/commits/783052cd23b443cbda3ee0fa9d63d0e3f1d76eb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/showmethekey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/showmethekey/package.nix b/pkgs/by-name/sh/showmethekey/package.nix
index 9b59ac29a67f..6c85efa23372 100644
--- a/pkgs/by-name/sh/showmethekey/package.nix
+++ b/pkgs/by-name/sh/showmethekey/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "showmethekey";
-  version = "1.21.0";
+  version = "1.22.0";
 
   src = fetchFromGitHub {
     owner = "AlynxZhou";
     repo = "showmethekey";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YcRlcfkdSF3z+5raIECdJsnxYP0ij8P2aHAODrblzP4=";
+    hash = "sha256-JmOIzyggqzfMMzpBGgRKkrcfqGLiVK5FXIGUH3wrQFI=";
   };
 
   nativeBuildInputs = [
