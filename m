From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remotebox: 3.6 -> 3.7
Date: Tue, 26 Aug 2025 12:47:16 +0000
Message-ID: <437106.patch.8ec4816f7691@nixpkgs.nixlore.dev>
In-Reply-To: <437106@nixpkgs.nixlore.dev>
References: <437106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437106/commits/8ec4816f76918ca582a0b71f0be8fecc38361d5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remotebox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remotebox/package.nix b/pkgs/by-name/re/remotebox/package.nix
index 68f3ae90709e..10d88c4c3542 100644
--- a/pkgs/by-name/re/remotebox/package.nix
+++ b/pkgs/by-name/re/remotebox/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "remotebox";
-  version = "3.6";
+  version = "3.7";
 
   src = fetchurl {
     url = "http://remotebox.knobgoblin.org.uk/downloads/RemoteBox-${version}.tar.bz2";
-    sha256 = "sha256-e9qDNKdfLOOlml/8BHuSBIGNbh2eO5H4OmBuANtPXvs=";
+    sha256 = "sha256-ZrVd6xgH+Je4TyqR0rJ3L5jFnaF/8DjIAGJMvzOTd38=";
   };
 
   buildInputs = with perlPackages; [
