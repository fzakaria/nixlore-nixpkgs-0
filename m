From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leanify: 0.4.3-unstable-2025-12-12 -> 0.4.3-unstable-2026-06-05
Date: Mon, 08 Jun 2026 21:35:08 +0000
Message-ID: <529677.patch.00e5cee4a58a@nixpkgs.nixlore.dev>
In-Reply-To: <529677@nixpkgs.nixlore.dev>
References: <529677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529677/commits/00e5cee4a58a31c63a26a12542d644263e6def0f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa5bfc912568458c8bf879ebfaf8e5e8856e700c)
---
 pkgs/by-name/le/leanify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/leanify/package.nix b/pkgs/by-name/le/leanify/package.nix
index 9e7bed6792ec..9a8c142fe30c 100644
--- a/pkgs/by-name/le/leanify/package.nix
+++ b/pkgs/by-name/le/leanify/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "leanify";
-  version = "0.4.3-unstable-2025-12-12";
+  version = "0.4.3-unstable-2026-06-05";
 
   src = fetchFromGitHub {
     owner = "JayXon";
     repo = "Leanify";
-    rev = "d2ba1671056e022623e8445f5700670bc05204bf";
-    hash = "sha256-MXQnJyA6z01lodes6CINV7mzbRr6GnZaMAsjloGJzeg=";
+    rev = "dc557c4027fc8a7479c4a71506c75c98ea8829f9";
+    hash = "sha256-jyz0F0mY4z0lFA5a1ibJKHYKb35MvuVhFct2Him/my8=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
