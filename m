From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmime3: 3.2.15 -> 3.2.16
Date: Wed, 02 Dec 2026 16:42:30 +0000
Message-ID: <596703.patch.3d4ad8b62b54@nixpkgs.nixlore.dev>
In-Reply-To: <596703@nixpkgs.nixlore.dev>
References: <596703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596703/commits/3d4ad8b62b543f1844da4a6f446512a68fa0b774
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gmime/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gmime/3.nix b/pkgs/development/libraries/gmime/3.nix
index 5bbd1eb557c1..a4be96716dae 100644
--- a/pkgs/development/libraries/gmime/3.nix
+++ b/pkgs/development/libraries/gmime/3.nix
@@ -14,13 +14,13 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "3.2.15";
+  version = "3.2.16";
   pname = "gmime";
 
   src = fetchurl {
     # https://github.com/jstedfast/gmime/releases
     url = "https://github.com/jstedfast/gmime/releases/download/${version}/gmime-${version}.tar.xz";
-    hash = "sha256-hM0qSBonlw7Dm1yV9y2wJnIpBKLM8/29V7KAzy0CtcQ=";
+    hash = "sha256-xjO3nkN18nSuTfsZp8ehqNaH69UC3jnuNSEFIGgZU0I=";
   };
 
   outputs = [
