From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunshine: remove pcre
Date: Sat, 30 May 2026 12:40:21 +0000
Message-ID: <525943.patch.c3cae566bffd@nixpkgs.nixlore.dev>
In-Reply-To: <525943@nixpkgs.nixlore.dev>
References: <525943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525943/commits/c3cae566bffd5a653d9ca9cac8268fa38ffc2f1e
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunshine/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 49006ab1c7d1..b3ee2368c6cf 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -29,7 +29,6 @@
   libcap,
   libgbm,
   curl,
-  pcre,
   pcre2,
   python3,
   libuuid,
@@ -166,7 +165,6 @@ stdenv'.mkDerivation (finalAttrs: {
     libevdev
     libcap
     libdrm
-    pcre
     pcre2
     libuuid
     libselinux
