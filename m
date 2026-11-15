From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-readers-s3: 0.7.0 -> 0.8.0
Date: Sun, 15 Nov 2026 04:43:29 +0000
Message-ID: <588467.patch.55b717c068f7@nixpkgs.nixlore.dev>
In-Reply-To: <588467@nixpkgs.nixlore.dev>
References: <588467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588467/commits/55b717c068f71da9df2f2afbde71708668ea1e4f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-readers-s3/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-readers-s3/default.nix b/pkgs/development/python-modules/llama-index-readers-s3/default.nix
index d886a6d5b6f7..f8d2ac32376d 100644
--- a/pkgs/development/python-modules/llama-index-readers-s3/default.nix
+++ b/pkgs/development/python-modules/llama-index-readers-s3/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-readers-s3";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_readers_s3";
     inherit (finalAttrs) version;
-    hash = "sha256-CC3cO+/ns2USy2fif9gXzHYqoFRNa8RxH29gXFhktO8=";
+    hash = "sha256-9/9mOW4TivdnpCOs4n7U25f2YexKVy0dPQioZ0hgQak=";
   };
 
   build-system = [ hatchling ];
