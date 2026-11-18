From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iottack: 0.2.6 -> 0.3.0
Date: Wed, 18 Nov 2026 08:40:16 +0000
Message-ID: <589818.patch.291b9d70b088@nixpkgs.nixlore.dev>
In-Reply-To: <589818@nixpkgs.nixlore.dev>
References: <589818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589818/commits/291b9d70b088b011bb31000dae4e91e92c66736c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/inradii/iottack/compare/0.2.6...0.3.0

Changelog: https://github.com/inradii/iottack/releases/tag/0.3.0
---
 pkgs/by-name/io/iottack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/io/iottack/package.nix b/pkgs/by-name/io/iottack/package.nix
index e45cf1674dbe..5852d9fc3d66 100644
--- a/pkgs/by-name/io/iottack/package.nix
+++ b/pkgs/by-name/io/iottack/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iottack";
-  version = "0.2.6";
+  version = "0.3.0";
 
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "inradii";
     repo = "iottack";
     tag = finalAttrs.version;
-    hash = "sha256-MywvMN24b1yLhAa6YJw2nX5e8T6ht+Ar+PyB6d9NB4s=";
+    hash = "sha256-cCSBkSTKjey2mpINbdM/hFUe3wGRo/N4apBQji9bRvc=";
   };
 
   cargoHash = "sha256-lV1Q386TW2Y8n3nZFcX0kxujyLjJBRfRsWmZs/xswq0=";
