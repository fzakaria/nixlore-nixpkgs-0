From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valdi: 1.0.11 -> 1.1.0
Date: Thu, 04 Jun 2026 15:25:50 +0000
Message-ID: <528002.patch.b6c1b0f1e00b@nixpkgs.nixlore.dev>
In-Reply-To: <528002@nixpkgs.nixlore.dev>
References: <528002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528002/commits/b6c1b0f1e00b60b8475c339313c0854633eeedfb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valdi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/valdi/package.nix b/pkgs/by-name/va/valdi/package.nix
index 40364ef56f81..367f428e089a 100644
--- a/pkgs/by-name/va/valdi/package.nix
+++ b/pkgs/by-name/va/valdi/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage rec {
   pname = "valdi";
-  version = "1.0.11";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "Snapchat";
     repo = "Valdi";
-    rev = "e4f8ab9fa885ac044121ae61186164e36824f18a";
-    hash = "sha256-VWcV7Jg4B50gtMm/6vDZqIo7PG8rqVSA4e9fn3Jw5eI=";
+    rev = "d0f3ae863e218c776af1789bcd9848b148ed1a64";
+    hash = "sha256-HJmWPlLC1/2etwEm+xSfOwcbXY1qx+QlM0QgDJ4FIcg=";
   };
 
   passthru.updateScript = ./update.sh;
