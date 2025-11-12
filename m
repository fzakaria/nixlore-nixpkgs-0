From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyspread: 2.4 -> 2.4.3
Date: Wed, 12 Nov 2025 07:50:43 +0000
Message-ID: <460871.patch.1a61a7ce09ae@nixpkgs.nixlore.dev>
In-Reply-To: <460871@nixpkgs.nixlore.dev>
References: <460871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460871/commits/1a61a7ce09ae4e4450ff095eb70918bb2446ffd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyspread/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyspread/package.nix b/pkgs/by-name/py/pyspread/package.nix
index 1eef51e14bae..84b744c0716f 100644
--- a/pkgs/by-name/py/pyspread/package.nix
+++ b/pkgs/by-name/py/pyspread/package.nix
@@ -10,10 +10,10 @@
 let
   # get rid of rec
   pname = "pyspread";
-  version = "2.4";
+  version = "2.4.3";
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-MZlR2Rap5oMRfCmswg9W//FYFkSEki7eyMNhLoGZgJM=";
+    hash = "sha256-WIKb4xqlGtZVIhsJWwBt2Ksh0Z2pQhfP5z9Jq43Mw1c=";
   };
   inherit (libsForQt5)
     qtsvg
