From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartgit: 26.1.050 -> 26.1.052
Date: Fri, 14 Aug 2026 19:07:27 +0000
Message-ID: <552736.patch.3c6f277811eb@nixpkgs.nixlore.dev>
In-Reply-To: <552736@nixpkgs.nixlore.dev>
References: <552736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552736/commits/3c6f277811ebc65fba4d563d41c772e99c6c77f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartgit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
index c358a08e788a..6f07585cf8dd 100644
--- a/pkgs/by-name/sm/smartgit/package.nix
+++ b/pkgs/by-name/sm/smartgit/package.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "smartgit";
-  version = "26.1.050";
+  version = "26.1.052";
 
   src = fetchurl {
     url = "https://download.smartgit.dev/smartgit/smartgit-${
       builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
     }-no-git-linux-amd64.tar.gz";
-    hash = "sha256-qPScqvGvbUv1soSvM0qKHJBKsvVpOSKXscOriVm+HI4=";
+    hash = "sha256-7fROWENB++s33v5TmSw94o3HimSMHr5nHsq4TJq2vac=";
   };
 
   nativeBuildInputs = [ wrapGAppsHook3 ];
