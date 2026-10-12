From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rassumfrassum: 0.3.4 -> 0.3.5
Date: Mon, 12 Oct 2026 04:50:00 +0000
Message-ID: <573072.patch.7778087ae40b@nixpkgs.nixlore.dev>
In-Reply-To: <573072@nixpkgs.nixlore.dev>
References: <573072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573072/commits/7778087ae40be2815445ba5a78142cba15cf8d28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rassumfrassum/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rassumfrassum/package.nix b/pkgs/by-name/ra/rassumfrassum/package.nix
index 88a5fa2ecc66..8fbf9f66f34f 100644
--- a/pkgs/by-name/ra/rassumfrassum/package.nix
+++ b/pkgs/by-name/ra/rassumfrassum/package.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "0.3.4";
+  version = "0.3.5";
 in
 python3Packages.buildPythonApplication {
   pname = "rassumfrassum";
@@ -20,7 +20,7 @@ python3Packages.buildPythonApplication {
     owner = "joaotavora";
     repo = "rassumfrassum";
     tag = "v${version}";
-    hash = "sha256-q8Pv+E+UejK3z5xCw44Gji2xJ01uIo18qS5LHpLc5HE=";
+    hash = "sha256-O9maAqmlj941aT7Y4rQ8Mwcgf9MCtffrH+rnzz1hBhY=";
   };
 
   postPatch = ''
