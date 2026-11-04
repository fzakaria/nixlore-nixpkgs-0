From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] amiberry: 8.3.0 -> 8.5.0
Date: Wed, 04 Nov 2026 09:04:41 +0000
Message-ID: <583112.patch.ba8dbb70c96e@nixpkgs.nixlore.dev>
In-Reply-To: <583112@nixpkgs.nixlore.dev>
References: <583112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583112/commits/ba8dbb70c96e71874707e2ef5369565cd24ca3b9
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/BlitterStudio/amiberry/releases/tag/v8.5.0
---
 pkgs/by-name/am/amiberry/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
index 7051a3b72c19..6b712a853918 100644
--- a/pkgs/by-name/am/amiberry/package.nix
+++ b/pkgs/by-name/am/amiberry/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amiberry";
-  version = "8.3.0";
+  version = "8.5.0";
 
   src = fetchFromGitHub {
     owner = "BlitterStudio";
     repo = "amiberry";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8kkI+xINpV58riZxwJOycy0sJ0lmcMc5OFLOUkSrKiE=";
+    hash = "sha256-lYkscGoSVgiZbVwvoR0hXpKbnfRloiKL0NGhnD5NItU=";
   };
 
   nativeBuildInputs = [
