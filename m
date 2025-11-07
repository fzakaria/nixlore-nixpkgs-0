From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] ycmd: 0-unstable-2025-{06-16 -> 10-24}
Date: Fri, 07 Nov 2025 02:35:53 +0000
Message-ID: <459340.patch.5bf390d89edc@nixpkgs.nixlore.dev>
In-Reply-To: <459340@nixpkgs.nixlore.dev>
References: <459340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459340/commits/5bf390d89edc5e9439425a245f41efcb62de3b40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yc/ycmd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yc/ycmd/package.nix b/pkgs/by-name/yc/ycmd/package.nix
index 6978a1b60085..3b2b06cbefaa 100644
--- a/pkgs/by-name/yc/ycmd/package.nix
+++ b/pkgs/by-name/yc/ycmd/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation {
   pname = "ycmd";
-  version = "0-unstable-2025-06-16";
+  version = "0-unstable-2025-10-24";
 
   # required for third_party directory creation
   src = fetchFromGitHub {
     owner = "ycm-core";
     repo = "ycmd";
-    rev = "9160b4eee67ea61c8501bad36d061bcec5340021";
+    rev = "7895484ad55e0cbd0686e882891d59661f183476";
     hash = "sha256-MSzYX1vXuhd4TNxUfHWaRu7O0r89az1XjZBIZ6B3gBk=";
     fetchSubmodules = true;
   };
