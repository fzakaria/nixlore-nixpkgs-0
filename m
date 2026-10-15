From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] groonga: 16.1.2 -> 16.1.3
Date: Thu, 15 Oct 2026 04:54:05 +0000
Message-ID: <574250.patch.5f7b5067d906@nixpkgs.nixlore.dev>
In-Reply-To: <574250@nixpkgs.nixlore.dev>
References: <574250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574250/commits/5f7b5067d906df42b919c637dd7e1d387dec7664
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/groonga/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/groonga/package.nix b/pkgs/by-name/gr/groonga/package.nix
index 74ff5b5934e7..1c9125ed0c59 100644
--- a/pkgs/by-name/gr/groonga/package.nix
+++ b/pkgs/by-name/gr/groonga/package.nix
@@ -25,11 +25,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "groonga";
-  version = "16.1.2";
+  version = "16.1.3";
 
   src = fetchurl {
     url = "https://packages.groonga.org/source/groonga/groonga-${finalAttrs.version}.tar.gz";
-    hash = "sha256-MxM6806HcFIsXoAJbrbZTsiMUwIBrsga1DCtcHP5Mgo=";
+    hash = "sha256-YeHI8WceIte/TNjDUAK5Z00puoKuLL5oNdc9OkWvICs=";
   };
 
   patches = [
