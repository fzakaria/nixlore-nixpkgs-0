From: "Ruud van Asseldonk" <dev@ruuda.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libressl_4_3: 4.3.2 -> 4.3.4
Date: Wed, 04 Nov 2026 22:25:56 +0000
Message-ID: <583345.patch.e30be9b427c2@nixpkgs.nixlore.dev>
In-Reply-To: <583345@nixpkgs.nixlore.dev>
References: <583345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583345/commits/e30be9b427c2e050f0b7e7a07c8166521743e929
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release includes the patch that we previously carried, so it can be
removed from 4.3 here.
---
 pkgs/by-name/li/libressl/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index 753e9c22cbd4..2d694805fcca 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -173,11 +173,9 @@ in
   # 4.3 was released April 2026 and will become unsupported on May 19, 2027,
   # one year after the release of OpenBSD 7.9.
   libressl_4_3 = generic {
-    version = "4.3.2";
-    hash = "sha256-7fAa7iTGXWnmqe/LnUS82mgv+dTzu72V55Th36kIR7U=";
-    patches = [
-      tls-default-ca-patch
-    ];
+    version = "4.3.4";
+    hash = "sha256-V8iy+Mb5UFWHq67dqwA+okPWFe237XGVeWgSH8Yxa9Y=";
+    patches = [ ];
   };
 
   # 4.4 was released October 2026 and will become unsupported on October 20,
