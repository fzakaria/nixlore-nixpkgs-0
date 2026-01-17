From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/65] python3Packages.troposphere: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:56:07 +0000
Message-ID: <481065.patch.df728d8acdb3@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/df728d8acdb36f1f2274fcd5cb662146f22e439a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/troposphere/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/troposphere/default.nix b/pkgs/development/python-modules/troposphere/default.nix
index cdb909b505a8..ef626df9bd36 100644
--- a/pkgs/development/python-modules/troposphere/default.nix
+++ b/pkgs/development/python-modules/troposphere/default.nix
@@ -4,8 +4,6 @@
   buildPythonPackage,
   cfn-flip,
   fetchFromGitHub,
-  pythonOlder,
-  typing-extensions,
   unittestCheckHook,
 }:
 
@@ -21,7 +19,7 @@ buildPythonPackage rec {
     hash = "sha256-s7eb8W/QjD+lNmq3bPhCP3tH8VV/xNf3cE2dGzWAgFk=";
   };
 
-  propagatedBuildInputs = [ cfn-flip ] ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ];
+  propagatedBuildInputs = [ cfn-flip ];
 
   nativeCheckInputs = [
     awacs
