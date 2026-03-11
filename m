From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mypy-protobuf_3_6: 3.6.0 -> 4.0.0
Date: Wed, 11 Mar 2026 00:55:05 +0000
Message-ID: <498686.patch.ef28ec482b97@nixpkgs.nixlore.dev>
In-Reply-To: <498686@nixpkgs.nixlore.dev>
References: <498686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498686/commits/ef28ec482b97fbc1be52e12cdb3a1caf1c48cc77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-protobuf_3_6/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-protobuf_3_6/default.nix b/pkgs/development/python-modules/mypy-protobuf_3_6/default.nix
index d51ab7a1a898..e0db4aaa83b8 100644
--- a/pkgs/development/python-modules/mypy-protobuf_3_6/default.nix
+++ b/pkgs/development/python-modules/mypy-protobuf_3_6/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mypy-protobuf";
-  version = "3.6.0";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nipunn1313";
     repo = "mypy-protobuf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YBm/qfmas0kPmzhlgAwCdT8nsnC45fj2bhK3cXpvANo=";
+    hash = "sha256-io28P01wvV9y9ool4RQUV7ODb/r5ZeBhZb5ZUsi3m4M=";
   };
 
   pythonRelaxDeps = [ "protobuf" ];
