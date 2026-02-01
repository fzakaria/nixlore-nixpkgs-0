From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ramfetch: set pname
Date: Sun, 01 Feb 2026 23:00:41 +0000
Message-ID: <486076.patch.0a5e71ab8a96@nixpkgs.nixlore.dev>
In-Reply-To: <486076@nixpkgs.nixlore.dev>
References: <486076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486076/commits/0a5e71ab8a9613ef2f53583865277473e6482957
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ramfetch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/ramfetch/package.nix b/pkgs/by-name/ra/ramfetch/package.nix
index 7efd07c1022e..eda0928b261d 100644
--- a/pkgs/by-name/ra/ramfetch/package.nix
+++ b/pkgs/by-name/ra/ramfetch/package.nix
@@ -5,7 +5,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  name = "ramfetch";
+  pname = "ramfetch";
   version = "1.1.0a";
 
   src = fetchgit {
