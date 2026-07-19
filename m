From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shishi: reformat with "nixfmt -s"
Date: Sun, 19 Jul 2026 01:37:33 +0000
Message-ID: <543385.patch.672965b71d41@nixpkgs.nixlore.dev>
In-Reply-To: <543385@nixpkgs.nixlore.dev>
References: <543385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543385/commits/672965b71d4115da725ba3571554b8a938396ee1
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shishi/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sh/shishi/package.nix b/pkgs/by-name/sh/shishi/package.nix
index 8494d061d0d1..126e35f49ed1 100644
--- a/pkgs/by-name/sh/shishi/package.nix
+++ b/pkgs/by-name/sh/shishi/package.nix
@@ -40,15 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
     libgpg-error
     libtasn1
   ]
-  ++ lib.optionals usePam [
-    pam
-  ]
-  ++ lib.optionals useLibidn [
-    libidn
-  ]
-  ++ lib.optionals useGnutls [
-    gnutls
-  ];
+  ++ lib.optionals usePam [ pam ]
+  ++ lib.optionals useLibidn [ libidn ]
+  ++ lib.optionals useGnutls [ gnutls ];
 
   configureFlags = [
     "--sysconfdir=/etc"
