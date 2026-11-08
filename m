From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsukimi: add aws-lc
Date: Sun, 08 Nov 2026 20:19:56 +0000
Message-ID: <585084.patch.7e4acd6ac8c6@nixpkgs.nixlore.dev>
In-Reply-To: <585084@nixpkgs.nixlore.dev>
References: <585084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585084/commits/7e4acd6ac8c6dfd28797d3df7d92345d5b081ca9
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsukimi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ts/tsukimi/package.nix b/pkgs/by-name/ts/tsukimi/package.nix
index 700a5b1717b5..530dcaf60dad 100644
--- a/pkgs/by-name/ts/tsukimi/package.nix
+++ b/pkgs/by-name/ts/tsukimi/package.nix
@@ -24,6 +24,7 @@
   blueprint-compiler,
   glycin-loaders,
   libglycin,
+  aws-lc,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "tsukimi";
@@ -65,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     libglycin
     glycin-loaders
+    aws-lc
   ]
   ++ (with gst_all_1; [
     gstreamer
