From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.hf-xet: update for the great devendoring
Date: Thu, 29 Oct 2026 06:09:19 +0000
Message-ID: <580394.patch.9990dd603d50@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/9990dd603d5074a137eb3642309e764d07f420ab
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hf-xet/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hf-xet/default.nix b/pkgs/development/python-modules/hf-xet/default.nix
index e24807cbc279..d988e927824a 100644
--- a/pkgs/development/python-modules/hf-xet/default.nix
+++ b/pkgs/development/python-modules/hf-xet/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   rustPlatform,
-  openssl,
+  aws-lc,
 
   # tests
   cacert,
@@ -43,11 +43,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    openssl
+    aws-lc
   ];
 
-  env.OPENSSL_NO_VENDOR = 1;
-
   pythonImportsCheck = [ "hf_xet" ];
 
   nativeCheckInputs = [
