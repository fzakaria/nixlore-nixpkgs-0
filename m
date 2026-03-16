From: "Taylor Howard" <taylor.howard@absiko.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stb: 0-unstable-2023-01-29 -> 0-unstable-2025-10-25
Date: Mon, 16 Mar 2026 10:02:18 +0000
Message-ID: <500349.patch.72826d922b79@nixpkgs.nixlore.dev>
In-Reply-To: <500349@nixpkgs.nixlore.dev>
References: <500349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500349/commits/72826d922b79154d0ff14f8aa457e4fde2f1ec50
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates stb to include stb_image_resize2.h which is needed by gz-common.
---
 pkgs/by-name/st/stb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stb/package.nix b/pkgs/by-name/st/stb/package.nix
index 3283dcc11f17..d18279657178 100644
--- a/pkgs/by-name/st/stb/package.nix
+++ b/pkgs/by-name/st/stb/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stb";
-  version = "0-unstable-2023-01-29";
+  version = "0-unstable-2025-10-25";
 
   src = fetchFromGitHub {
     owner = "nothings";
     repo = "stb";
-    rev = "5736b15f7ea0ffb08dd38af21067c314d6a3aae9";
-    hash = "sha256-s2ASdlT3bBNrqvwfhhN6skjbmyEnUgvNOrvhgUSRj98=";
+    rev = "f1c79c02822848a9bed4315b12c8c8f3761e1296";
+    hash = "sha256-BlyXJtAI7WqXCTT3ylww8zoG0hBxaojJnQDvdQOXJPE=";
   };
 
   nativeBuildInputs = [ copyPkgconfigItems ];
