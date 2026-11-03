From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendht: 4.4.1 -> 4.4.104
Date: Tue, 03 Nov 2026 14:09:51 +0000
Message-ID: <582698.patch.fdc287a4caa0@nixpkgs.nixlore.dev>
In-Reply-To: <582698@nixpkgs.nixlore.dev>
References: <582698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582698/commits/fdc287a4caa06d1e94027d15ce01d0388fd0a718
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opendht/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opendht/package.nix b/pkgs/by-name/op/opendht/package.nix
index fc6ec39b75db..3ff96152e3c9 100644
--- a/pkgs/by-name/op/opendht/package.nix
+++ b/pkgs/by-name/op/opendht/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opendht";
-  version = "4.4.1";
+  version = "4.4.104";
 
   src = fetchFromGitHub {
     owner = "savoirfairelinux";
     repo = "opendht";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T9p/tWSNrU/MTkrLT3J33pO6q58YCmmHNOb/tbxk3YE=";
+    hash = "sha256-BcH5ufRCiltIEIQAlYRbsbcBq4AlUOasiKmyZRYAHSg=";
   };
 
   nativeBuildInputs = [
