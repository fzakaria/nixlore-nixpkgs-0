From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkmate: 1.7.0 -> 1.9.0
Date: Thu, 03 Dec 2026 21:38:39 +0000
Message-ID: <597218.patch.104542bda79c@nixpkgs.nixlore.dev>
In-Reply-To: <597218@nixpkgs.nixlore.dev>
References: <597218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597218/commits/104542bda79cfddc6ccf8f3511ed113644361eda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/checkmate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/checkmate/package.nix b/pkgs/by-name/ch/checkmate/package.nix
index aead9d0d9ffa..13ac13cd83d5 100644
--- a/pkgs/by-name/ch/checkmate/package.nix
+++ b/pkgs/by-name/ch/checkmate/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "checkmate";
-  version = "1.7.0";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "adedayo";
     repo = "checkmate";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-bRsZIaerjEFJ/hyaXiVLG9xIChA0+Qm5TrupVCagvl0=";
+    hash = "sha256-0nDV3sdotft/3HdeBFgY/7T2mIxEdAF6ZKA4mKu9N7A=";
   };
 
   vendorHash = "sha256-bXybxXl0qxHGLNTWaGWkLH6l8yrt9a37NMQO5cC2tyc=";
