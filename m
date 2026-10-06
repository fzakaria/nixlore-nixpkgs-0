From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] eiskaltdcpp: use lua5_5
Date: Tue, 06 Oct 2026 00:30:00 +0000
Message-ID: <570680.patch.8e336d3aae1d@nixpkgs.nixlore.dev>
In-Reply-To: <570680@nixpkgs.nixlore.dev>
References: <570680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570680/commits/8e336d3aae1db716ba190ba5508fcb788a367546
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/ei/eiskaltdcpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ei/eiskaltdcpp/package.nix b/pkgs/by-name/ei/eiskaltdcpp/package.nix
index f2d18858c0f1..6f6d282f488b 100644
--- a/pkgs/by-name/ei/eiskaltdcpp/package.nix
+++ b/pkgs/by-name/ei/eiskaltdcpp/package.nix
@@ -11,7 +11,7 @@
   pcre2,
   libidn2,
   libidn,
-  lua5,
+  lua5_5,
   miniupnpc,
   aspell,
   gettext,
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
     pcre2
     libidn2
     libidn
-    lua5
+    lua5_5
     miniupnpc
     aspell
     gettext
