From: "Ruud van Asseldonk" <dev@ruuda.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libressl_4_4: 4.4.0 -> 4.4.1
Date: Thu, 19 Nov 2026 15:41:17 +0000
Message-ID: <590505.patch.4fa15ed4cb30@nixpkgs.nixlore.dev>
In-Reply-To: <590505@nixpkgs.nixlore.dev>
References: <590505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590505/commits/4fa15ed4cb3040530b976e559f355b1825073335
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream release notes include a security fix:

> Fix an out of bounds read that may happen during renegotiation in
> TLSv1.2.
---
 pkgs/by-name/li/libressl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index 9eed94f17307..015c3b3b4171 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -171,8 +171,8 @@ in
   # 4.4 was released October 2026 and will become unsupported on October 20,
   # 2027, one year after the release of OpenBSD 8.0.
   libressl_4_4 = generic {
-    version = "4.4.0";
-    hash = "sha256-fQJSKtUHC5rbMuslPsq84YEYSjdQz2WrrAZ17pCGh8E=";
+    version = "4.4.1";
+    hash = "sha256-KQzfG1PAhiVdwwLxGLmGAqRE6a5tEem/3YybG2CqOiI=";
     patches = [ ];
   };
 }
