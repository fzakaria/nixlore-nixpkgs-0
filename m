From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mailcap: added a mirror
Date: Thu, 12 Nov 2026 11:55:55 +0000
Message-ID: <587156.patch.7d1dc4b69ce6@nixpkgs.nixlore.dev>
In-Reply-To: <587156@nixpkgs.nixlore.dev>
References: <587156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587156/commits/7d1dc4b69ce68a0c8d67bae7111e680b5ed9c3d2
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailcap/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mailcap/package.nix b/pkgs/by-name/ma/mailcap/package.nix
index 78cb29c0ec79..5ee63a260cb0 100644
--- a/pkgs/by-name/ma/mailcap/package.nix
+++ b/pkgs/by-name/ma/mailcap/package.nix
@@ -18,7 +18,10 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.1.54";
 
   src = fetchurl {
-    url = "https://releases.pagure.org/mailcap/mailcap-${finalAttrs.version}.tar.xz";
+    urls = [
+      "https://releases.pagure.org/mailcap/mailcap-${finalAttrs.version}.tar.xz"
+      "https://distfiles.alpinelinux.org/distfiles/v3.17/mailcap-${finalAttrs.version}.tar.xz"
+    ];
     hash = "sha256-mkAyIC/A0rCFj0GxZzianP5SrCTsKC5kebkHZTGd4RM=";
   };
 
