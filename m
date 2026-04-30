From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qjackctl: 1.0.5 -> 1.0.6
Date: Thu, 30 Apr 2026 12:37:56 +0000
Message-ID: <515049.patch.7f5b104771fa@nixpkgs.nixlore.dev>
In-Reply-To: <515049@nixpkgs.nixlore.dev>
References: <515049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515049/commits/7f5b104771faf90ebbf2aa337e9fe9adc35ebd09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qj/qjackctl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qj/qjackctl/package.nix b/pkgs/by-name/qj/qjackctl/package.nix
index 3ab1abdc4678..6f709a412022 100644
--- a/pkgs/by-name/qj/qjackctl/package.nix
+++ b/pkgs/by-name/qj/qjackctl/package.nix
@@ -13,14 +13,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.0.5";
+  version = "1.0.6";
   pname = "qjackctl";
 
   src = fetchFromGitHub {
     owner = "rncbc";
     repo = "qjackctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A4zoKqEO84kOfPwrkngv3EEXegCOs4QqFaS9KmgcKf4=";
+    hash = "sha256-EZR6E6swVRcD8uKZm8zCtps/P/marCfhdUaaOvArayo=";
   };
 
   buildInputs = [
