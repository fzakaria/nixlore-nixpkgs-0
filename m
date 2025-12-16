From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode-unstable: 1.16.0-unstable-2025-08-08 -> 1.16.0-unstable-2025-12-11
Date: Tue, 16 Dec 2025 22:09:25 +0000
Message-ID: <471472.patch.538c50572ba9@nixpkgs.nixlore.dev>
In-Reply-To: <471472@nixpkgs.nixlore.dev>
References: <471472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471472/commits/538c50572ba94ddc3e5ddbad194dc08d4cc3d5f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renode-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
index a9f77aa6edf2..a773f819cdb1 100644
--- a/pkgs/by-name/re/renode-unstable/package.nix
+++ b/pkgs/by-name/re/renode-unstable/package.nix
@@ -15,13 +15,13 @@ let
 in
 renode.overrideAttrs (old: rec {
   pname = "renode-unstable";
-  version = "1.16.0-unstable-2025-08-08";
+  version = "1.16.0-unstable-2025-12-11";
 
   src = fetchFromGitHub {
     owner = "renode";
     repo = "renode";
-    rev = "194d90650a9337a05cd81e8855474773d23d4396";
-    hash = "sha256-oRtbjup5RKbVzKMTa0yiY1gGhDqUrQ4N3SgwQ7lm8Ho=";
+    rev = "e61a4063ec362b099704e6d8f9734cdf792aeeb0";
+    hash = "sha256-ucQguZZSNKa0nEOTCdcLyDlaBnRgi/7Yb6VunNG/iSg=";
     fetchSubmodules = true;
   };
 
