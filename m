From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ntc-templates: 9.2.0 -> 9.3.0
Date: Fri, 18 Sep 2026 10:18:05 +0000
Message-ID: <564538.patch.9e3db41a8df6@nixpkgs.nixlore.dev>
In-Reply-To: <564538@nixpkgs.nixlore.dev>
References: <564538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564538/commits/9e3db41a8df6b9e9c5337052d842c3a8891023a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ntc-templates/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ntc-templates/default.nix b/pkgs/development/python-modules/ntc-templates/default.nix
index 33bcc241bb6a..0c77a73574b3 100644
--- a/pkgs/development/python-modules/ntc-templates/default.nix
+++ b/pkgs/development/python-modules/ntc-templates/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "ntc-templates";
-  version = "9.2.0";
+  version = "9.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "networktocode";
     repo = "ntc-templates";
     tag = "v${version}";
-    hash = "sha256-iKG1+sc/J+PdFNNmmqCR9xmw7KVuP0P2mNPqHiZDe7M=";
+    hash = "sha256-lBzn6ZSjd8Vrpb9vHIH/joSSjwSNIRHBMDhrIyx+QzY=";
   };
 
   build-system = [ poetry-core ];
