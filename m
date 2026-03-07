From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.llama-parse: 0.6.90 -> 0.6.94
Date: Sat, 07 Mar 2026 14:24:42 +0000
Message-ID: <497583.patch.a319d142252a@nixpkgs.nixlore.dev>
In-Reply-To: <497583@nixpkgs.nixlore.dev>
References: <497583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497583/commits/a319d142252a7793b7e35b7edbbedc3a9e66675c
X-GitHub-Login: r-ryantm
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
