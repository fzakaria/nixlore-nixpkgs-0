From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsd: 4.15.2 -> 4.15.3
Date: Thu, 15 Oct 2026 01:02:35 +0000
Message-ID: <574212.patch.ab4e2b6183d4@nixpkgs.nixlore.dev>
In-Reply-To: <574212@nixpkgs.nixlore.dev>
References: <574212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574212/commits/ab4e2b6183d4e982f7f358da26a8ce05420203ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ns/nsd/package.nix b/pkgs/by-name/ns/nsd/package.nix
index 9ed08e0d8602..ad6f8210fde9 100644
--- a/pkgs/by-name/ns/nsd/package.nix
+++ b/pkgs/by-name/ns/nsd/package.nix
@@ -33,11 +33,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nsd";
-  version = "4.15.2";
+  version = "4.15.3";
 
   src = fetchurl {
     url = "https://www.nlnetlabs.nl/downloads/nsd/nsd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-u01XdTwswqZByS2rECEBbSX7S5cpIL9PC7uMQMGpzOI=";
+    hash = "sha256-bNMjNU69+Mah61oU7M4lxpU0ATtw57AZfZFc1YGrUww=";
   };
 
   nativeBuildInputs = [
