From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scaleway: 2.12.0 -> 2.13.0
Date: Wed, 25 Nov 2026 15:47:06 +0000
Message-ID: <593140.patch.e38cd647ada3@nixpkgs.nixlore.dev>
In-Reply-To: <593140@nixpkgs.nixlore.dev>
References: <593140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593140/commits/e38cd647ada379300dd390830e8822d29e2bdfee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scaleway/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scaleway/default.nix b/pkgs/development/python-modules/scaleway/default.nix
index 19deb88dbdaa..53eb0e1129b0 100644
--- a/pkgs/development/python-modules/scaleway/default.nix
+++ b/pkgs/development/python-modules/scaleway/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scaleway";
-  version = "2.12.0";
+  version = "2.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scaleway";
     repo = "scaleway-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-JvlCCy0RrOUGuwWcWqQdvRfCVtooNvkjpIBxb6NPOSY=";
+    hash = "sha256-M4M+y3GTHMXzOlwFxbJgEX3CDiQ3xQ2mLXkSxQLThK8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
