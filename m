From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.grpcio-status: drop obsolete dependency patch
Date: Fri, 31 Jul 2026 14:15:54 +0000
Message-ID: <547769.patch.cbed87a91067@nixpkgs.nixlore.dev>
In-Reply-To: <547769@nixpkgs.nixlore.dev>
References: <547769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547769/commits/cbed87a91067e7ec7c2197b8631ea76907b23527
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio-status/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-status/default.nix b/pkgs/development/python-modules/grpcio-status/default.nix
index a2b947890e22..887d9922a116 100644
--- a/pkgs/development/python-modules/grpcio-status/default.nix
+++ b/pkgs/development/python-modules/grpcio-status/default.nix
@@ -24,11 +24,6 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-XK8ounGEuB9hi19/CUhZ/SVBv0KdIYm7vNcVycLNzuI=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-warn 'protobuf>=4.21.6' 'protobuf'
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
