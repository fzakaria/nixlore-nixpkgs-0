From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] shairport-sync: remove duplicated --with-stdout configure flag
Date: Fri, 20 Feb 2026 03:00:55 +0000
Message-ID: <492341.patch.94081af8d172@nixpkgs.nixlore.dev>
In-Reply-To: <492341@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341/commits/94081af8d17240aa7b7db5ad1a6b9a4b0e41c29a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shairport-sync/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sh/shairport-sync/package.nix b/pkgs/by-name/sh/shairport-sync/package.nix
index 10951c7864e3..8204c1fc5003 100644
--- a/pkgs/by-name/sh/shairport-sync/package.nix
+++ b/pkgs/by-name/sh/shairport-sync/package.nix
@@ -116,7 +116,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--without-configfiles"
     "--sysconfdir=/etc"
     "--with-ssl=openssl"
-    "--with-stdout"
   ]
   ++ optional enableAvahi "--with-avahi"
   ++ optional enablePulse "--with-pa"
