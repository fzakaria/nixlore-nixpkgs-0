From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discount: 3.0.1.2 -> 3.0.1.3
Date: Wed, 10 Jun 2026 13:25:16 +0000
Message-ID: <530359.patch.3e47b7972bd4@nixpkgs.nixlore.dev>
In-Reply-To: <530359@nixpkgs.nixlore.dev>
References: <530359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530359/commits/3e47b7972bd4c6c2f4a5c815c98a2f442e7e8e6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discount/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/discount/package.nix b/pkgs/by-name/di/discount/package.nix
index 528697595f60..9816bffee910 100644
--- a/pkgs/by-name/di/discount/package.nix
+++ b/pkgs/by-name/di/discount/package.nix
@@ -5,14 +5,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.0.1.2";
+  version = "3.0.1.3";
   pname = "discount";
 
   src = fetchFromGitHub {
     owner = "Orc";
     repo = "discount";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QZmbc3imBlQmFgTjtepEx2HqsfW93yqqUy0LN5WWKwM=";
+    hash = "sha256-b3cC/dWfhkuYSPGmuJIiAcvEdN5KAMjPYeit1lr546o=";
   };
 
   patches = [ ./fix-configure-path.patch ];
