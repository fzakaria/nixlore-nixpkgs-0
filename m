From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jazz2: 3.8.0 -> 3.9.0
Date: Tue, 20 Oct 2026 13:41:22 +0000
Message-ID: <576410.patch.d74e4f1b5220@nixpkgs.nixlore.dev>
In-Reply-To: <576410@nixpkgs.nixlore.dev>
References: <576410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576410/commits/d74e4f1b522075c1a2f6bce3b2c848e7287c3654
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jazz2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jazz2/package.nix b/pkgs/by-name/ja/jazz2/package.nix
index b91f0ac1a758..a25411567d34 100644
--- a/pkgs/by-name/ja/jazz2/package.nix
+++ b/pkgs/by-name/ja/jazz2/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jazz2";
-  version = "3.8.0";
+  version = "3.9.0";
 
   src = fetchFromGitHub {
     owner = "deathkiller";
     repo = "jazz2-native";
     tag = finalAttrs.version;
-    hash = "sha256-EhHa4bg9qWPxNTYptKn4kEjZEwQTQvX/GATbAVYjtl0=";
+    hash = "sha256-QDrLoD8X8Ooe8duz/EQ++MYMtJE5w/QKTQn/ZZ6tKOY=";
   };
 
   patches = [ ./nocontent.patch ];
