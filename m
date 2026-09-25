From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] sunshine: remove pcre
Date: Fri, 25 Sep 2026 21:45:38 +0000
Message-ID: <566972.patch.cc0b635950ff@nixpkgs.nixlore.dev>
In-Reply-To: <566972@nixpkgs.nixlore.dev>
References: <566972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566972/commits/cc0b635950ff479751ba4cdb6f36d324f3147c84
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c3cae566bffd5a653d9ca9cac8268fa38ffc2f1e)
Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/su/sunshine/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 02649db755de..5ab604a56198 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -30,7 +30,6 @@
   libcap,
   libgbm,
   curl,
-  pcre,
   pcre2,
   python3,
   libuuid,
@@ -204,7 +203,6 @@ stdenv'.mkDerivation (finalAttrs: {
     libevdev
     libcap
     libdrm
-    pcre
     pcre2
     libuuid
     libselinux
