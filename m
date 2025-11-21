From: =?utf-8?q?Kalle_Ahlstr=C3=B6m?= <kalle.ahlstrom@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: update to use latest LTS (v24)
Date: Fri, 21 Nov 2025 00:32:03 +0000
Message-ID: <463595.patch.2781dcb3fdab@nixpkgs.nixlore.dev>
In-Reply-To: <463595@nixpkgs.nixlore.dev>
References: <463595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463595/commits/2781dcb3fdabb0fa981d808e16b2d23555cae08d
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15d6f79d95a0..c354717624bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3213,9 +3213,9 @@ with pkgs;
 
   nixnote2 = libsForQt5.callPackage ../applications/misc/nixnote2 { };
 
-  nodejs = nodejs_22;
-  nodejs-slim = nodejs-slim_22;
-  corepack = corepack_22;
+  nodejs = nodejs_24;
+  nodejs-slim = nodejs-slim_24;
+  corepack = corepack_24;
 
   nodejs_20 = callPackage ../development/web/nodejs/v20.nix { };
   nodejs-slim_20 = callPackage ../development/web/nodejs/v20.nix { enableNpm = false; };
