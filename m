From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-parse: 0.6.90 -> 0.6.94
Date: Thu, 12 Mar 2026 11:24:59 +0000
Message-ID: <499224.patch.d87f80ea43d5@nixpkgs.nixlore.dev>
In-Reply-To: <499224@nixpkgs.nixlore.dev>
References: <499224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499224/commits/d87f80ea43d504144981f04d4e70d44230b533ea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-parse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-parse/default.nix b/pkgs/development/python-modules/llama-parse/default.nix
index 365d60aafbe9..670b479069f2 100644
--- a/pkgs/development/python-modules/llama-parse/default.nix
+++ b/pkgs/development/python-modules/llama-parse/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "llama-parse";
-  version = "0.6.90";
+  version = "0.6.94";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_parse";
     inherit version;
-    hash = "sha256-7OqBGrj6lKe4Y90NNYQRPGMFRRM2i64ix6LYtnzPOu0=";
+    hash = "sha256-2eQ0fsbKoenVJmzF1NiymimqDQlI2SGibHPT5Kr1unI=";
   };
 
   build-system = [ hatchling ];
