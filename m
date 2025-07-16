From: "Danylo Kondratiev" <danylo@posteo.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] guile-json-rpc: 0.4.5a -> 0.5.0
Date: Wed, 16 Jul 2025 17:52:33 +0000
Message-ID: <425857.patch.85e89ffa43c4@nixpkgs.nixlore.dev>
In-Reply-To: <425857@nixpkgs.nixlore.dev>
References: <425857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425857/commits/85e89ffa43c4e9239d677a043a51a295b556ad26
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-json-rpc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-json-rpc/package.nix b/pkgs/by-name/gu/guile-json-rpc/package.nix
index 608377ed231e..60022c2dedfa 100644
--- a/pkgs/by-name/gu/guile-json-rpc/package.nix
+++ b/pkgs/by-name/gu/guile-json-rpc/package.nix
@@ -9,14 +9,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-json-rpc";
-  version = "0.4.5a";
+  version = "0.5.0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "rgherdt";
     repo = "scheme-json-rpc";
     tag = finalAttrs.version;
-    hash = "sha256-sTJxPxHKovMOxfu5jM/6EpB9RFpG+9E3388xeE2Fpgw=";
+    hash = "sha256-xCykgq0L6PDqjXfNwsqV9u1nFiK9t+qCUgIgzZoIsxc=";
   };
 
   strictDeps = true;
