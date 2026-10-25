From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtraceevent: 1.9.0 -> 1.9.1
Date: Sun, 25 Oct 2026 01:06:06 +0000
Message-ID: <578584.patch.10b2fd748562@nixpkgs.nixlore.dev>
In-Reply-To: <578584@nixpkgs.nixlore.dev>
References: <578584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578584/commits/10b2fd74856295b60f2368fb9a63a79da753e896
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtraceevent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtraceevent/package.nix b/pkgs/by-name/li/libtraceevent/package.nix
index 74825f37cc0c..8c113c22cbc4 100644
--- a/pkgs/by-name/li/libtraceevent/package.nix
+++ b/pkgs/by-name/li/libtraceevent/package.nix
@@ -15,12 +15,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtraceevent";
-  version = "1.9.0";
+  version = "1.9.1";
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/libs/libtrace/libtraceevent.git";
     tag = "libtraceevent-${finalAttrs.version}";
-    hash = "sha256-4KuF+UNMWxfxXYVlS0cBY5/p242UQ/NoRRVK+wmn04E=";
+    hash = "sha256-ZsY9ahMjqFUXTP+Vy2iyjEOsX/keA5F8OEylarOqE0M=";
   };
 
   postPatch = ''
