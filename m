From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openrsync: unstable-2025-01-27 -> 0.5.0-unstable-2026-05-31
Date: Thu, 11 Jun 2026 17:42:57 +0000
Message-ID: <530801.patch.6df24e2bafcb@nixpkgs.nixlore.dev>
In-Reply-To: <530801@nixpkgs.nixlore.dev>
References: <530801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530801/commits/6df24e2bafcb61b580223e734bcefca694de959f
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/op/openrsync/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openrsync/package.nix b/pkgs/by-name/op/openrsync/package.nix
index f741ecda5751..a26b95a6b74b 100644
--- a/pkgs/by-name/op/openrsync/package.nix
+++ b/pkgs/by-name/op/openrsync/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "openrsync";
-  version = "unstable-2025-01-27";
+  version = "0.5.0-unstable-2026-05-31";
 
   src = fetchFromGitHub {
     owner = "kristapsdz";
     repo = "openrsync";
-    rev = "a257c0f495af2b5ee6b41efc6724850a445f87ed";
-    hash = "sha256-pc1lo8d5FY8/1K2qUWzSlrSnA7jnRg4FQRyHqC8I38k=";
+    rev = "48070e68d73f67d6922b2ffc8c2dee9754e659c6";
+    hash = "sha256-9ApkHIak1/XQn1nMwdC0iiZEzZI2gHCOIj8P6bQPFyA=";
   };
 
   # Uses oconfigure
