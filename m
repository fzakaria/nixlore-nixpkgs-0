From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libipuz: 0.5.4 -> 0.5.5
Date: Mon, 07 Sep 2026 12:47:26 +0000
Message-ID: <560880.patch.486b00b88a68@nixpkgs.nixlore.dev>
In-Reply-To: <560880@nixpkgs.nixlore.dev>
References: <560880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560880/commits/486b00b88a68e3f3da030226b1a243ec0fda9c95
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.gnome.org/jrb/libipuz/-/blob/0.5.5/NEWS.md

diff: https://gitlab.gnome.org/jrb/libipuz/-/compare/0.5.4...0.5.5
---
 pkgs/by-name/li/libipuz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libipuz/package.nix b/pkgs/by-name/li/libipuz/package.nix
index baf41200cd3a..bb1991373f5f 100644
--- a/pkgs/by-name/li/libipuz/package.nix
+++ b/pkgs/by-name/li/libipuz/package.nix
@@ -14,14 +14,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libipuz";
-  version = "0.5.4";
+  version = "0.5.5";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "jrb";
     repo = "libipuz";
     rev = finalAttrs.version;
-    hash = "sha256-rUFYPtedcNqba2OLPo9nSjyGxuc3Q3RNoOmZx+RUOcU=";
+    hash = "sha256-si+cc129oXLzD1o1MFcaxieIw8vPzWP8dbAnd4inF0Y=";
   };
 
   cargoRoot = "libipuz/rust";
