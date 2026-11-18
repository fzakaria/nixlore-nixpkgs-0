From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-readers-database: 0.7.0 -> 0.8.0
Date: Wed, 18 Nov 2026 08:04:28 +0000
Message-ID: <589806.patch.5a2278959e95@nixpkgs.nixlore.dev>
In-Reply-To: <589806@nixpkgs.nixlore.dev>
References: <589806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589806/commits/5a2278959e952705c97ff3830d59c0bbfc1b8773
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-readers-database/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-readers-database/default.nix b/pkgs/development/python-modules/llama-index-readers-database/default.nix
index 3f1d2dbad916..1ef45f34b21d 100644
--- a/pkgs/development/python-modules/llama-index-readers-database/default.nix
+++ b/pkgs/development/python-modules/llama-index-readers-database/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-readers-database";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_readers_database";
     inherit (finalAttrs) version;
-    hash = "sha256-5Ffw3Ro7+vmskRI8xr1gRTxgEyMCn7GWHn6I4mEcnoY=";
+    hash = "sha256-UK+omoo20E99vWkN9kLTsZ7DSK+0ZI7wIzQHnrASmJI=";
   };
 
   build-system = [ hatchling ];
