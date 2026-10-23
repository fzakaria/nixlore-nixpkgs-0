From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.authlib: remove unused arguments
Date: Fri, 23 Oct 2026 17:37:45 +0000
Message-ID: <577964.patch.4cc3417abf53@nixpkgs.nixlore.dev>
In-Reply-To: <577964@nixpkgs.nixlore.dev>
References: <577964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577964/commits/4cc3417abf53da3a5bde2adccf993660b8fff83b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cf013fec9051eae81a5b717ebbeb6cd05e8dddf1)
---
 pkgs/development/python-modules/authlib/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/authlib/default.nix b/pkgs/development/python-modules/authlib/default.nix
index 45754efc55e7..a0dee56e3a0b 100644
--- a/pkgs/development/python-modules/authlib/default.nix
+++ b/pkgs/development/python-modules/authlib/default.nix
@@ -8,18 +8,15 @@
   flask,
   httpx2,
   joserfc,
-  mock,
   django,
   anyio,
   pytest-django,
   pytest-asyncio,
   pycryptodomex,
   pytestCheckHook,
-  python-multipart,
   requests,
   setuptools,
   starlette,
-  werkzeug,
 }:
 
 buildPythonPackage (finalAttrs: {
