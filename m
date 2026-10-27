From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jive: 7.46 -> 8.1
Date: Tue, 27 Oct 2026 12:53:06 +0000
Message-ID: <579646.patch.34cd51157cf2@nixpkgs.nixlore.dev>
In-Reply-To: <579646@nixpkgs.nixlore.dev>
References: <579646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579646/commits/34cd51157cf2376ef792fd2b2053f591f44e7b8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jive/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jive/package.nix b/pkgs/by-name/ji/jive/package.nix
index e92d27fade9a..7ffacca7fd6f 100644
--- a/pkgs/by-name/ji/jive/package.nix
+++ b/pkgs/by-name/ji/jive/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "jive";
-  version = "7.46";
+  version = "8.1";
 
   src = fetchurl {
     url = "https://repo.maven.apache.org/maven2/org/tango-controls/Jive/${finalAttrs.version}/Jive-${finalAttrs.version}-jar-with-dependencies.jar";
-    hash = "sha256-AbxTRFi5dCsN/HENTI/o3hBQKZM+cFtJxT3A8RKpQM4=";
+    hash = "sha256-Rni1iUBjrWktwcopRIsBXYRHkJ6ce7p6LzeG0934Jqg=";
   };
 
   dontUnpack = true;
