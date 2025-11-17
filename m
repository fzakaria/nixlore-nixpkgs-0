From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paps: pin fmt version
Date: Mon, 17 Nov 2025 05:20:13 +0000
Message-ID: <462474.patch.92a6fbbd0f35@nixpkgs.nixlore.dev>
In-Reply-To: <462474@nixpkgs.nixlore.dev>
References: <462474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462474/commits/92a6fbbd0f35f132b368206e034263876b5693f8
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build with latest (fmt_12); pinning to fmt_11.
---
 pkgs/by-name/pa/paps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paps/package.nix b/pkgs/by-name/pa/paps/package.nix
index 20d66b612011..a65c15564fd2 100644
--- a/pkgs/by-name/pa/paps/package.nix
+++ b/pkgs/by-name/pa/paps/package.nix
@@ -6,7 +6,7 @@
   meson,
   ninja,
   pkg-config,
-  fmt,
+  fmt_11,
   glib,
   pango,
   versionCheckHook,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
   buildInputs = [
-    fmt
+    fmt_11
     glib
     pango
   ];
