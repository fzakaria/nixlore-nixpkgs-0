From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rc-9front: 0-unstable-2026-05-01 -> 0-unstable-2026-06-20
Date: Fri, 26 Jun 2026 03:28:36 +0000
Message-ID: <535460.patch.ade5d2a2aded@nixpkgs.nixlore.dev>
In-Reply-To: <535460@nixpkgs.nixlore.dev>
References: <535460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535460/commits/ade5d2a2adedd4ea62d4ba65e3a0edfc9e07f713
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rc-9front/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rc/rc-9front/package.nix b/pkgs/by-name/rc/rc-9front/package.nix
index c1bc3744cac2..0fc330e440b9 100644
--- a/pkgs/by-name/rc/rc-9front/package.nix
+++ b/pkgs/by-name/rc/rc-9front/package.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation {
   pname = "rc-9front";
-  version = "0-unstable-2026-05-01";
+  version = "0-unstable-2026-06-20";
 
   src = fetchFrom9Front {
     domain = "shithub.us";
     owner = "cinap_lenrek";
     repo = "rc";
-    rev = "1884d8fe62c22b3bb0676f570c25473faa340c3c";
-    hash = "sha256-+WxkK0iWqDk2ySLeI3BQsUbKqwsqULJtv61+0Sch9MQ=";
+    rev = "b7d36ddb71a2469b226727506c17d9e875e2e668";
+    hash = "sha256-6Smtv/D2r4R4/wo6EWimhbWQQCUf+gcNln9+YBFoFsY=";
   };
 
   strictDeps = true;
