From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pulumi-aws: 7.43.0 -> 7.55.0
Date: Sat, 11 Apr 2026 05:42:52 +0000
Message-ID: <508848.patch.526ca721bfe6@nixpkgs.nixlore.dev>
In-Reply-To: <508848@nixpkgs.nixlore.dev>
References: <508848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508848/commits/526ca721bfe6344c15ad2f5a66f6c7031316c9b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pulumi-aws/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pulumi-aws/default.nix b/pkgs/development/python-modules/pulumi-aws/default.nix
index de9304bc699c..49b4fd1a1302 100644
--- a/pkgs/development/python-modules/pulumi-aws/default.nix
+++ b/pkgs/development/python-modules/pulumi-aws/default.nix
@@ -11,14 +11,14 @@
 buildPythonPackage rec {
   pname = "pulumi-aws";
   # Version is independent of pulumi's.
-  version = "7.43.0";
+  version = "7.55.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pulumi";
     repo = "pulumi-aws";
     tag = "v${version}";
-    hash = "sha256-TAwRlBMtP/HnasaEb4Pl4LAzhwugbo/jKcZ4Z+cadJM=";
+    hash = "sha256-uM09zQ/Y458AEAC8pIphmzwhkpRs8qjmjuWSklQJV7w=";
   };
 
   sourceRoot = "${src.name}/sdk/python";
