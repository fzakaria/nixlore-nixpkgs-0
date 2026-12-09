From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srtp: 2.8.1 -> 2.8.3
Date: Wed, 09 Dec 2026 07:57:08 +0000
Message-ID: <599729.patch.347e24f28a0d@nixpkgs.nixlore.dev>
In-Reply-To: <599729@nixpkgs.nixlore.dev>
References: <599729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599729/commits/347e24f28a0dca7c3359db44440b5304aced1943
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srtp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sr/srtp/package.nix b/pkgs/by-name/sr/srtp/package.nix
index e917d7b948ca..aa88503a33ca 100644
--- a/pkgs/by-name/sr/srtp/package.nix
+++ b/pkgs/by-name/sr/srtp/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libsrtp";
-  version = "2.8.1";
+  version = "2.8.3";
 
   src = fetchFromGitHub {
     owner = "cisco";
     repo = "libsrtp";
     rev = "v${version}";
-    sha256 = "sha256-kLuz3gPVDhm1fzcrXL4xky+hrTprJbcxgQCyb4nVThQ=";
+    sha256 = "sha256-liSxl0a6MZnJU5qG3SEMoc4OYkxppOw2hGe5VVEHF1M=";
   };
 
   outputs = [
