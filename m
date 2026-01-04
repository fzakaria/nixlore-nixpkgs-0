From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.llama-index-vector-stores-chroma: remove disabled
Date: Sun, 04 Jan 2026 02:53:37 +0000
Message-ID: <476768.patch.fe4c7b0f3acd@nixpkgs.nixlore.dev>
In-Reply-To: <476768@nixpkgs.nixlore.dev>
References: <476768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476768/commits/fe4c7b0f3acdad69304c1b99ae13f370f11c02c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove restriction for Python version older than 3.8.
---
 .../llama-index-vector-stores-chroma/default.nix               | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-vector-stores-chroma/default.nix b/pkgs/development/python-modules/llama-index-vector-stores-chroma/default.nix
index c967c3ddb6ff..12640bfef912 100644
--- a/pkgs/development/python-modules/llama-index-vector-stores-chroma/default.nix
+++ b/pkgs/development/python-modules/llama-index-vector-stores-chroma/default.nix
@@ -5,7 +5,6 @@
   fetchPypi,
   hatchling,
   llama-index-core,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   version = "0.5.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchPypi {
     pname = "llama_index_vector_stores_chroma";
     inherit version;
