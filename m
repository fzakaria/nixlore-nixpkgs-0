From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jazz2: 3.7.0 -> 3.8.0
Date: Sat, 29 Aug 2026 03:48:55 +0000
Message-ID: <557598.patch.cb3fdb646765@nixpkgs.nixlore.dev>
In-Reply-To: <557598@nixpkgs.nixlore.dev>
References: <557598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557598/commits/cb3fdb646765ff571034c6de470dcba965cc186a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jazz2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jazz2/package.nix b/pkgs/by-name/ja/jazz2/package.nix
index b94f7a85df52..b91f0ac1a758 100644
--- a/pkgs/by-name/ja/jazz2/package.nix
+++ b/pkgs/by-name/ja/jazz2/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jazz2";
-  version = "3.7.0";
+  version = "3.8.0";
 
   src = fetchFromGitHub {
     owner = "deathkiller";
     repo = "jazz2-native";
     tag = finalAttrs.version;
-    hash = "sha256-6knXNPK5IfXYtFf4+hx9jFhDvqrOWk9QnvBrM0NA8d0=";
+    hash = "sha256-EhHa4bg9qWPxNTYptKn4kEjZEwQTQvX/GATbAVYjtl0=";
   };
 
   patches = [ ./nocontent.patch ];
