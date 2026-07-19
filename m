From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvpaper: 1.8 -> 1.9
Date: Sun, 19 Jul 2026 02:11:12 +0000
Message-ID: <543390.patch.8c029eb201eb@nixpkgs.nixlore.dev>
In-Reply-To: <543390@nixpkgs.nixlore.dev>
References: <543390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543390/commits/8c029eb201eb14af545d9a8c02beb9755d1e3ec6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpvpaper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpvpaper/package.nix b/pkgs/by-name/mp/mpvpaper/package.nix
index 33d26f584fde..3323d7ff222a 100644
--- a/pkgs/by-name/mp/mpvpaper/package.nix
+++ b/pkgs/by-name/mp/mpvpaper/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpvpaper";
-  version = "1.8";
+  version = "1.9";
 
   src = fetchFromGitHub {
     owner = "GhostNaN";
     repo = "mpvpaper";
     rev = finalAttrs.version;
-    sha256 = "sha256-JTlZSl8CZmWx7YTd0T58pwq10L1GKXNfAw0XlIsz7F8=";
+    sha256 = "sha256-FpwMhzYmbjwvbpJd6xDRka6h2bvgsqdopqP5deQKXSA=";
   };
 
   strictDeps = true;
