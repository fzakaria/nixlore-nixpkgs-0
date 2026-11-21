From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iottack: 0.3.0 -> 0.4.0
Date: Sat, 21 Nov 2026 22:53:38 +0000
Message-ID: <591512.patch.87821da939fb@nixpkgs.nixlore.dev>
In-Reply-To: <591512@nixpkgs.nixlore.dev>
References: <591512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591512/commits/87821da939fb7e7e5740f8b772ecdcd3d6042836
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/inradii/iottack/compare/0.3.0...0.4.0

Changelog: https://github.com/inradii/iottack/releases/tag/0.4.0
---
 pkgs/by-name/io/iottack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/io/iottack/package.nix b/pkgs/by-name/io/iottack/package.nix
index 5852d9fc3d66..780065f29807 100644
--- a/pkgs/by-name/io/iottack/package.nix
+++ b/pkgs/by-name/io/iottack/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iottack";
-  version = "0.3.0";
+  version = "0.4.0";
 
   __structuredAttrs = true;
 
@@ -22,10 +22,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "inradii";
     repo = "iottack";
     tag = finalAttrs.version;
-    hash = "sha256-cCSBkSTKjey2mpINbdM/hFUe3wGRo/N4apBQji9bRvc=";
+    hash = "sha256-TkkFvrDLqPIjX4FDnoHZwFiAUxHTaNDzVk1kJXqFNvc=";
   };
 
-  cargoHash = "sha256-lV1Q386TW2Y8n3nZFcX0kxujyLjJBRfRsWmZs/xswq0=";
+  cargoHash = "sha256-Z1ojN1de/f4xTIjAlYK1nlp5uL+hH7oPFY3emq13epc=";
 
   nativeBuildInputs = [
     pkg-config
