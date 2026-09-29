From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] budgie-desktop-services: 1.0.2 -> 1.0.3
Date: Tue, 29 Sep 2026 12:41:13 +0000
Message-ID: <568241.patch.f3bd1486c086@nixpkgs.nixlore.dev>
In-Reply-To: <568241@nixpkgs.nixlore.dev>
References: <568241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568241/commits/f3bd1486c086195643cbf989b2f7b30fbcec443d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://forge.moderndesktop.dev/BuddiesOfBudgie/budgie-desktop-services/compare/1.0.2...1.0.3
---
 pkgs/by-name/bu/budgie-desktop-services/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-desktop-services/package.nix b/pkgs/by-name/bu/budgie-desktop-services/package.nix
index 4bf24d317998..b10057eaad22 100644
--- a/pkgs/by-name/bu/budgie-desktop-services/package.nix
+++ b/pkgs/by-name/bu/budgie-desktop-services/package.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "budgie-desktop-services";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitea {
     domain = "forge.moderndesktop.dev";
     owner = "BuddiesOfBudgie";
     repo = "budgie-desktop-services";
     tag = finalAttrs.version;
-    hash = "sha256-YOa2pUePp33d1xKF7HrBX2EkjEQsRmzoiJMq72fl3CE=";
+    hash = "sha256-k3gpDQ61GZT1DW/Otk/JBj30it9Ogp8OjL5LZVKDL7Q=";
   };
 
   nativeBuildInputs = [
