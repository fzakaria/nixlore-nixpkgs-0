From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinyobjloader: 1.0.7 -> 2.0.1
Date: Sat, 05 Dec 2026 23:30:52 +0000
Message-ID: <598133.patch.6b98aa537d85@nixpkgs.nixlore.dev>
In-Reply-To: <598133@nixpkgs.nixlore.dev>
References: <598133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598133/commits/6b98aa537d85d7332c3bfd0f5fd6ede04aa8310f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyobjloader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tinyobjloader/package.nix b/pkgs/by-name/ti/tinyobjloader/package.nix
index 295498f39818..aec0c44f2b81 100644
--- a/pkgs/by-name/ti/tinyobjloader/package.nix
+++ b/pkgs/by-name/ti/tinyobjloader/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinyobjloader";
-  version = "1.0.7";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "tinyobjloader";
     repo = "tinyobjloader";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-BNffbicnLTGK2GQ2/bB328LFU9fqHxrpAVj2hJaekWc=";
+    sha256 = "sha256-s6SqphnZlVEp+J5GEYQzI7c+/ZxfbthXBqV+2t84Ghs=";
   };
 
   nativeBuildInputs = [ cmake ];
