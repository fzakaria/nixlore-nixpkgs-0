From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typr: 1.0.1.21 -> 1.0.21
Date: Sat, 27 Sep 2025 00:53:54 +0000
Message-ID: <446491.patch.ef5986c7d078@nixpkgs.nixlore.dev>
In-Reply-To: <446491@nixpkgs.nixlore.dev>
References: <446491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446491/commits/ef5986c7d078e563a7cda0ce5447d65e69ceebb7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ty/typr/package.nix b/pkgs/by-name/ty/typr/package.nix
index 5cefd1e1be40..b556b48520aa 100644
--- a/pkgs/by-name/ty/typr/package.nix
+++ b/pkgs/by-name/ty/typr/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "typr";
-  version = "1.0.1.21";
+  version = "1.0.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DriftingOtter";
     repo = "Typr";
     tag = version;
-    hash = "sha256-49e5tnX/vea3xLJP62Sj2gCdjbfsulIU48X/AR/3IBI=";
+    hash = "sha256-p9+Xk5iUr4QjSXtdgYboRqZjPOmpKje6z6DEdOLDu3U=";
   };
 
   build-system = with python3Packages; [ setuptools ];
