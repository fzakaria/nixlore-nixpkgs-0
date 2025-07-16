From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] selinux-python: 3.8.1 -> 3.9
Date: Wed, 16 Jul 2025 13:36:25 +0000
Message-ID: <425787.patch.5ea571ae11b4@nixpkgs.nixlore.dev>
In-Reply-To: <425787@nixpkgs.nixlore.dev>
References: <425787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425787/commits/5ea571ae11b4d6f8f004beabe9a4df75bc29250b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/selinux-python/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/selinux-python/package.nix b/pkgs/by-name/se/selinux-python/package.nix
index 2d05e602d171..f21078e35489 100644
--- a/pkgs/by-name/se/selinux-python/package.nix
+++ b/pkgs/by-name/se/selinux-python/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "selinux-python";
-  version = "3.8.1";
+  version = "3.9";
 
   inherit (libsepol) se_url;
 
   src = fetchurl {
     url = "${finalAttrs.se_url}/${finalAttrs.version}/selinux-python-${finalAttrs.version}.tar.gz";
-    hash = "sha256-dJAlv6SqDgCb8//EVdVloY1Ntxz+eWvkQFghcXIGwlo=";
+    hash = "sha256-3PpfGRnct+e3dYUZlOtcg7dYDcSWzS0fc4Z9+gdNIzk=";
   };
 
   strictDeps = true;
