From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gehomesdk: 2025.11.5 -> 2026.2.0
Date: Mon, 23 Feb 2026 03:57:56 +0000
Message-ID: <493209.patch.f5b6b1323e86@nixpkgs.nixlore.dev>
In-Reply-To: <493209@nixpkgs.nixlore.dev>
References: <493209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493209/commits/f5b6b1323e86b9ec9dce72e29cc16bd4d0d58d34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gehomesdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gehomesdk/default.nix b/pkgs/development/python-modules/gehomesdk/default.nix
index 492f239d5ab7..9c8b7a47913a 100644
--- a/pkgs/development/python-modules/gehomesdk/default.nix
+++ b/pkgs/development/python-modules/gehomesdk/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "gehomesdk";
-  version = "2025.11.5";
+  version = "2026.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-HS33yTE+3n0DKRD4+cr8zAE+xcW1ca7q8inQ7qwKJMA=";
+    hash = "sha256-+BWGkUDKd+9QGbdXuLjmJxLm1xUv0dpIRlPlDkUJ25w=";
   };
 
   build-system = [ setuptools ];
