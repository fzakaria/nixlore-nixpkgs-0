From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] borgmatic: 2.0.13 -> 2.1.0
Date: Sat, 17 Jan 2026 02:12:27 +0000
Message-ID: <480880.patch.28a66fd11caf@nixpkgs.nixlore.dev>
In-Reply-To: <480880@nixpkgs.nixlore.dev>
References: <480880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480880/commits/28a66fd11cafbbb4508f6240b9ed02bae7b7fa36
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/borgmatic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/borgmatic/package.nix b/pkgs/by-name/bo/borgmatic/package.nix
index e4a1eadabdbb..421c24120126 100644
--- a/pkgs/by-name/bo/borgmatic/package.nix
+++ b/pkgs/by-name/bo/borgmatic/package.nix
@@ -15,12 +15,12 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "borgmatic";
-  version = "2.0.13";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-0Prjgh/L5nCo3CNXZccNW9Dz3d6jIfrXDZmy5fL6zrU=";
+    hash = "sha256-SV8h+/o0EwcGhi1EcQkhz/9uCgeERGQBKZVUgEaGXmQ=";
   };
 
   passthru.updateScript = nix-update-script { };
