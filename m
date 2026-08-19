From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnss-mysql: 1.7.2 -> 1.7.3
Date: Wed, 19 Aug 2026 21:06:08 +0000
Message-ID: <554472.patch.912dca685997@nixpkgs.nixlore.dev>
In-Reply-To: <554472@nixpkgs.nixlore.dev>
References: <554472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554472/commits/912dca685997d51bc2db9be4ab16419208bb93fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnss-mysql/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnss-mysql/package.nix b/pkgs/by-name/li/libnss-mysql/package.nix
index 33256cad349c..87d5424eddde 100644
--- a/pkgs/by-name/li/libnss-mysql/package.nix
+++ b/pkgs/by-name/li/libnss-mysql/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnss-mysql";
-  version = "1.7.2";
+  version = "1.7.3";
 
   src = fetchFromGitHub {
     owner = "saknopper";
     repo = "libnss-mysql";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-/oeUe94NfOzKrHhiIEW0cMXP5pAqPHulRO82JwPrv5I=";
+    sha256 = "sha256-DjkiyTQ4t5PdBrVqcymZJKFdpA1+QlB5g7ykuJl4wlA=";
   };
 
   nativeBuildInputs = [
