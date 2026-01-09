From: "Theo Paris" <theo@theoparis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-lc: 1.66.0 -> 1.66.2
Date: Fri, 09 Jan 2026 06:15:53 +0000
Message-ID: <478308.patch.fa4c147b83ab@nixpkgs.nixlore.dev>
In-Reply-To: <478308@nixpkgs.nixlore.dev>
References: <478308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478308/commits/fa4c147b83abb73e87e1306d8d22a18e375cbea7
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Theo Paris <theo@theoparis.com>
Change-Id: Ifc53d04418629eadf6e52a3ead943e106a6a6964
---
 pkgs/by-name/aw/aws-lc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index c267a1335ca2..1c29029a20db 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-lc";
-  version = "1.66.0";
+  version = "1.66.2";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-lc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-OO9TWwaV/GlyrLl4C6oCFxIAeYfWjzvY7o//7OuoRDc=";
+    hash = "sha256-3vqXsx0T8+bGSfR0i8Mw4uBmEx8ck9UzaPj+uLCjDOE=";
   };
 
   outputs = [
