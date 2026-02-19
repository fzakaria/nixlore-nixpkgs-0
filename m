From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] chatd: move env variable(s) into env for structuredAttrs
Date: Thu, 19 Feb 2026 17:08:55 +0000
Message-ID: <492178.patch.b28bef2165b1@nixpkgs.nixlore.dev>
In-Reply-To: <492178@nixpkgs.nixlore.dev>
References: <492178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492178/commits/b28bef2165b17225170f220cef17e9d805abb29a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chatd/package.nix b/pkgs/by-name/ch/chatd/package.nix
index 70e5ba36afeb..5a7a52e44a68 100644
--- a/pkgs/by-name/ch/chatd/package.nix
+++ b/pkgs/by-name/ch/chatd/package.nix
@@ -24,7 +24,7 @@ buildNpmPackage rec {
   };
 
   makeCacheWritable = true; # sharp tries to build stuff in node_modules
-  ELECTRON_SKIP_BINARY_DOWNLOAD = true;
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = true;
 
   npmDepsHash = "sha256-jvGvhgNhY+wz/DFS7NDtmzKXbhHbNF3i0qVQoFFeB0M=";
 
