From: "c6rg0" <gdrozbik08@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Iaito: 6.0.7 -> 6.0.8
Date: Tue, 13 Jan 2026 23:25:26 +0000
Message-ID: <479860.patch.5fc9ec4eff39@nixpkgs.nixlore.dev>
In-Reply-To: <479860@nixpkgs.nixlore.dev>
References: <479860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479860/commits/5fc9ec4eff395b12e71bdaa7c8bee9ac8405d040
X-GitHub-Login: c6rg0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/iaito/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ia/iaito/package.nix b/pkgs/by-name/ia/iaito/package.nix
index 4edb3551cf30..8719bb48a294 100644
--- a/pkgs/by-name/ia/iaito/package.nix
+++ b/pkgs/by-name/ia/iaito/package.nix
@@ -11,14 +11,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "iaito";
-  version = "6.0.7";
+  version = "6.0.8";
 
   srcs = [
     (fetchFromGitHub {
       owner = "radareorg";
       repo = "iaito";
       tag = finalAttrs.version;
-      hash = "sha256-sATBtjNboSnk3j1PVm60HZO1MDw1A4FRttVp0M4t+/I=";
+      hash = "sha256-8WQZiTycHiiJfCJvGRMhHyiysk3CuOow5PLzkKNV6FQ=";
       name = "main";
     })
     (fetchFromGitHub {
