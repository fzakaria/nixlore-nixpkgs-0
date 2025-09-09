From: "skoove" <zie@skoove.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vintagestory: 1.21.0 -> 1.21.1
Date: Tue, 09 Sep 2025 10:37:06 +0000
Message-ID: <441424.patch.7b04f942cf74@nixpkgs.nixlore.dev>
In-Reply-To: <441424@nixpkgs.nixlore.dev>
References: <441424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441424/commits/7b04f942cf745f4e43ce772a692b68bdd1315524
X-GitHub-Login: skoove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 58760acab935..59c02dd3a559 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -21,11 +21,11 @@
 
 stdenv.mkDerivation rec {
   pname = "vintagestory";
-  version = "1.21.0";
+  version = "1.21.1";
 
   src = fetchurl {
     url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_${version}.tar.gz";
-    hash = "sha256-90YQOur7UhXxDBkGLSMnXQK7iQ6+Z8Mqx9PEG6FEXBs=";
+    hash = "sha256-6b0IXzTawRWdm2blOpMAIDqzzv/S7O3c+5k7xOhRFvI=";
   };
 
   nativeBuildInputs = [
