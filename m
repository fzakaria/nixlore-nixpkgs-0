From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastapi-pagination: 0.16.2 -> 0.16.3
Date: Sun, 22 Nov 2026 23:53:37 +0000
Message-ID: <591911.patch.d9c578e5ea58@nixpkgs.nixlore.dev>
In-Reply-To: <591911@nixpkgs.nixlore.dev>
References: <591911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591911/commits/d9c578e5ea583518ef8a6e3ef991da5faf766c8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/fastapi-pagination/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi-pagination/default.nix b/pkgs/development/python-modules/fastapi-pagination/default.nix
index d9b904c2c4eb..26d8a5135f02 100644
--- a/pkgs/development/python-modules/fastapi-pagination/default.nix
+++ b/pkgs/development/python-modules/fastapi-pagination/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastapi-pagination";
-  version = "0.16.2";
+  version = "0.16.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "uriyyo";
     repo = "fastapi-pagination";
     tag = finalAttrs.version;
-    hash = "sha256-qYNVI0otNgs9voImqRRFCWfT5mlsqq4vDSVreYEYhLA=";
+    hash = "sha256-7fVJ0qk4Gwr4PvJu8irOisn9FtobWNsQpzChJ3FybAE=";
   };
 
   build-system = [
