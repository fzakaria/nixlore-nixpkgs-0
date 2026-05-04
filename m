From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rc-9front: 0-unstable-2025-06-14 -> 0-unstable-2026-05-01
Date: Mon, 04 May 2026 10:01:07 +0000
Message-ID: <516417.patch.00258ebc5ebc@nixpkgs.nixlore.dev>
In-Reply-To: <516417@nixpkgs.nixlore.dev>
References: <516417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516417/commits/00258ebc5ebc995b80c80fab2308158ea81630f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rc-9front/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rc/rc-9front/package.nix b/pkgs/by-name/rc/rc-9front/package.nix
index 5267ca133582..c1bc3744cac2 100644
--- a/pkgs/by-name/rc/rc-9front/package.nix
+++ b/pkgs/by-name/rc/rc-9front/package.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation {
   pname = "rc-9front";
-  version = "0-unstable-2025-06-14";
+  version = "0-unstable-2026-05-01";
 
   src = fetchFrom9Front {
     domain = "shithub.us";
     owner = "cinap_lenrek";
     repo = "rc";
-    rev = "3e907e648d7263c159c604dc51aa8ca5d5fcd7f8";
-    hash = "sha256-XucMQXlGdMcs3piMKRgmQNhuirSQP9mKmXbfTWbuePg=";
+    rev = "1884d8fe62c22b3bb0676f570c25473faa340c3c";
+    hash = "sha256-+WxkK0iWqDk2ySLeI3BQsUbKqwsqULJtv61+0Sch9MQ=";
   };
 
   strictDeps = true;
