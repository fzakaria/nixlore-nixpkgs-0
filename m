From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vilfo-api-client: remove stale substituteInPlace
Date: Wed, 27 May 2026 10:38:40 +0000
Message-ID: <524801.patch.5000df4cd41c@nixpkgs.nixlore.dev>
In-Reply-To: <524801@nixpkgs.nixlore.dev>
References: <524801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524801/commits/5000df4cd41c354e9d37a16747a3a1dbf688cda9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vilfo-api-client/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/vilfo-api-client/default.nix b/pkgs/development/python-modules/vilfo-api-client/default.nix
index 5c4ac4ebd0f6..683f1d346f6a 100644
--- a/pkgs/development/python-modules/vilfo-api-client/default.nix
+++ b/pkgs/development/python-modules/vilfo-api-client/default.nix
@@ -28,11 +28,6 @@ buildPythonPackage (finalAttrs: {
     setuptools-scm
   ];
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace-fail "get-mac" "getmac"
-  '';
-
   dependencies = [
     getmac
     requests
