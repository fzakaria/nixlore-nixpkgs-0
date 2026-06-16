From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsasl: 2.2.3 -> 2.2.4
Date: Tue, 16 Jun 2026 13:21:49 +0000
Message-ID: <532323.patch.777e4bf50e78@nixpkgs.nixlore.dev>
In-Reply-To: <532323@nixpkgs.nixlore.dev>
References: <532323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532323/commits/777e4bf50e78156fa494f1b07990fe61137c7b4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsasl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gs/gsasl/package.nix b/pkgs/by-name/gs/gsasl/package.nix
index c34d638c5163..a7c69a525b13 100644
--- a/pkgs/by-name/gs/gsasl/package.nix
+++ b/pkgs/by-name/gs/gsasl/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gsasl";
-  version = "2.2.3";
+  version = "2.2.4";
 
   src = fetchurl {
     url = "mirror://gnu/gsasl/gsasl-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-/uNsZqwS0y078pp7Na2PREt5lv42m52l02/WrmScaOs=";
+    sha256 = "sha256-0yvhXv06BMsZsjL3Ib3KAsxq16tBXffXn7LdLA2j4L4=";
   };
 
   buildInputs = [
