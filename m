From: "Ruud van Asseldonk" <dev@ruuda.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libressl_4_3: 4.3.2 -> 4.3.4
Date: Fri, 06 Nov 2026 21:17:15 +0000
Message-ID: <584160.patch.acebe8c37fbb@nixpkgs.nixlore.dev>
In-Reply-To: <584160@nixpkgs.nixlore.dev>
References: <584160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584160/commits/acebe8c37fbb2250e005ce07419c16200e139e5d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release includes the patch that we previously carried, so it can be
removed from 4.3 here.

(cherry picked from commit e30be9b427c2e050f0b7e7a07c8166521743e929)
---
 pkgs/by-name/li/libressl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index 6f0faa1a563d..01a92e1cedee 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -154,7 +154,7 @@ in
   # 4.3 was released April 2026 and will become unsupported on May 19, 2027,
   # one year after the release of OpenBSD 7.9.
   libressl_4_3 = generic {
-    version = "4.3.2";
-    hash = "sha256-7fAa7iTGXWnmqe/LnUS82mgv+dTzu72V55Th36kIR7U=";
+    version = "4.3.4";
+    hash = "sha256-V8iy+Mb5UFWHq67dqwA+okPWFe237XGVeWgSH8Yxa9Y=";
   };
 }
