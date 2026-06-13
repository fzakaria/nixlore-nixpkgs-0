From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owncloud-client: 6.0.3 -> 7.2.0
Date: Sat, 13 Jun 2026 10:15:55 +0000
Message-ID: <531318.patch.814b28497ffe@nixpkgs.nixlore.dev>
In-Reply-To: <531318@nixpkgs.nixlore.dev>
References: <531318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531318/commits/814b28497ffec756ef435cd7fd11d7a867ab0051
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owncloud-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ow/owncloud-client/package.nix b/pkgs/by-name/ow/owncloud-client/package.nix
index 61d808d7c36e..a1af5408a45d 100644
--- a/pkgs/by-name/ow/owncloud-client/package.nix
+++ b/pkgs/by-name/ow/owncloud-client/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "owncloud-client";
-  version = "6.0.3";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "owncloud";
     repo = "client";
     tag = "v${version}";
-    hash = "sha256-RNa3i+Qf/cPE+TvYFt5FjbQcHgep3z/XBzno/EyJ3EQ==";
+    hash = "sha256-u8Z8aFjDNikR4goEaMATmnJn49PC+0ROWv5s/Tz8MI4=";
   };
 
   nativeBuildInputs = [
