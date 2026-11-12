From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mailcap: change alpine mirror and add wayback machine as a mirror
Date: Thu, 12 Nov 2026 11:55:57 +0000
Message-ID: <587156.patch.1adc5d117f3c@nixpkgs.nixlore.dev>
In-Reply-To: <587156@nixpkgs.nixlore.dev>
References: <587156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587156/commits/1adc5d117f3c4028e50ace43ec63445bac09c0bd
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailcap/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mailcap/package.nix b/pkgs/by-name/ma/mailcap/package.nix
index 76c8ea1335f3..b0affde08012 100644
--- a/pkgs/by-name/ma/mailcap/package.nix
+++ b/pkgs/by-name/ma/mailcap/package.nix
@@ -20,7 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchurl {
     urls = [
       "https://releases.pagure.org/mailcap/mailcap-${finalAttrs.version}.tar.xz"
-      "https://distfiles.alpinelinux.org/distfiles/v3.17/mailcap-${finalAttrs.version}.tar.xz"
+      "https://distfiles.alpinelinux.org/distfiles/v3.25/mailcap-${finalAttrs.version}.tar.xz"
+      "https://web.archive.org/web/20260824140020/https://releases.pagure.org/mailcap/mailcap-${finalAttrs.version}.tar.xz"
     ];
     hash = "sha256-mkAyIC/A0rCFj0GxZzianP5SrCTsKC5kebkHZTGd4RM=";
   };
