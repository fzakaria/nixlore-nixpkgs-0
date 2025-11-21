From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.partial-json-parser: 0.2.1.1.post6 -> 0.2.1.1.post7
Date: Fri, 21 Nov 2025 07:24:52 +0000
Message-ID: <463664.patch.9668b0967fae@nixpkgs.nixlore.dev>
In-Reply-To: <463664@nixpkgs.nixlore.dev>
References: <463664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463664/commits/9668b0967faec80bc57006822f9178651d0ac148
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/partial-json-parser/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/partial-json-parser/default.nix b/pkgs/development/python-modules/partial-json-parser/default.nix
index 6125d6a66c18..6c177db0aee1 100644
--- a/pkgs/development/python-modules/partial-json-parser/default.nix
+++ b/pkgs/development/python-modules/partial-json-parser/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "partial-json-parser";
-  version = "0.2.1.1.post6";
+  version = "0.2.1.1.post7";
   pyproject = true;
 
   src = fetchPypi {
     pname = "partial_json_parser";
     inherit version;
-    hash = "sha256-Q4lraJKWeCJMu+SISmpf6SUd7UswuLfX61aeX+6pOvw=";
+    hash = "sha256-hlkOG6a8tnOaLfwX0jI/Aoy1iE9MbOI9s3aZkTLJqSI=";
   };
 
   build-system = [ pdm-backend ];
