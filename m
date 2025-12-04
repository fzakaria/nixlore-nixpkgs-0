From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gz-utils: 3.1.1 -> 4.0.0
Date: Thu, 04 Dec 2025 08:50:50 +0000
Message-ID: <467775.patch.800e1a312920@nixpkgs.nixlore.dev>
In-Reply-To: <467775@nixpkgs.nixlore.dev>
References: <467775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467775/commits/800e1a3129201658cc6a49a0d3520b78b674130b
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gz/gz-utils/package.nix b/pkgs/by-name/gz/gz-utils/package.nix
index c41ec4ef71d7..6ce8d479f672 100644
--- a/pkgs/by-name/gz/gz-utils/package.nix
+++ b/pkgs/by-name/gz/gz-utils/package.nix
@@ -21,13 +21,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "gz-utils";
-  version = "3.1.1";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "gazebosim";
     repo = "gz-utils";
     tag = "gz-utils${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
-    hash = "sha256-fYzysdB608jfMb/EbqiGD4hXmPxcaVTUrt9Wx0dBlto=";
+    hash = "sha256-fZonC/o5CNHdK/R3IgEoo1llehy36MwvXPQCgFnP8Ls=";
   };
 
   outputs = [
