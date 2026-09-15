From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gguf: 10798 -> 10982
Date: Tue, 15 Sep 2026 12:52:10 +0000
Message-ID: <563573.patch.4bc49727edcc@nixpkgs.nixlore.dev>
In-Reply-To: <563573@nixpkgs.nixlore.dev>
References: <563573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563573/commits/4bc49727edcc5ee1d91a91aa20a8637fb7f4350a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gguf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gguf/default.nix b/pkgs/development/python-modules/gguf/default.nix
index 35c80f8df57e..5c7da2497208 100644
--- a/pkgs/development/python-modules/gguf/default.nix
+++ b/pkgs/development/python-modules/gguf/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gguf";
-  version = "10798";
+  version = "10982";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ggml-org";
     repo = "llama.cpp";
     tag = "b${finalAttrs.version}";
-    hash = "sha256-Si0PmgDGjq8iYrSkcdS+UDmg4J2RKvtHGDQaXT8wOtc=";
+    hash = "sha256-2NV4Gr0tB5SzT5W91HjNezwv3/2GZAoWmNh1sCUEG1k=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/gguf-py";
