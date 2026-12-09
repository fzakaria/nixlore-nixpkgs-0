From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foomatic-db: 0-unstable-2026-09-04 -> 0-unstable-2026-12-08
Date: Wed, 09 Dec 2026 15:53:07 +0000
Message-ID: <599892.patch.ac93f9f55219@nixpkgs.nixlore.dev>
In-Reply-To: <599892@nixpkgs.nixlore.dev>
References: <599892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599892/commits/ac93f9f55219db18fa0d9699705e6b3aa1460577
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only change
https://github.com/OpenPrinting/foomatic-db/commit/3029033f170819f788e06c4eb063fa67930f776b
fixes grayscale printing for the drivers
pxlcolor, pxldpl, pxlmono.
---
 pkgs/by-name/fo/foomatic-db/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/foomatic-db/package.nix b/pkgs/by-name/fo/foomatic-db/package.nix
index 2f7c349bab98..168399586bb0 100644
--- a/pkgs/by-name/fo/foomatic-db/package.nix
+++ b/pkgs/by-name/fo/foomatic-db/package.nix
@@ -15,15 +15,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "foomatic-db";
-  version = "0-unstable-2026-09-04";
+  version = "0-unstable-2026-12-08";
 
   src = fetchFromGitHub {
     # there is also a daily snapshot at the `downloadPage`,
     # but it gets deleted quickly and would provoke 404 errors
     owner = "OpenPrinting";
     repo = "foomatic-db";
-    rev = "76dd1e31354c189b2edd9ae8201285d622c89395";
-    hash = "sha256-rTowiKV4alVAw9qrqSARVL2Fl+soIzhwQYlANiRXI74=";
+    rev = "3029033f170819f788e06c4eb063fa67930f776b";
+    hash = "sha256-BFz6PPafa6Ot6A8xr36NG4qCmrZ0WjbJCxHQVAsuqEA=";
   };
 
   strictDeps = true;
