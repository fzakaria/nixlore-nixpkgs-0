From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse.plugins.matrix-synapse-s3-storage-provider: 1.6.1 -> 1.7.0
Date: Fri, 21 Aug 2026 15:05:40 +0000
Message-ID: <555091.patch.fc4ad7ab3172@nixpkgs.nixlore.dev>
In-Reply-To: <555091@nixpkgs.nixlore.dev>
References: <555091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555091/commits/fc4ad7ab3172373bd4424e4875bb4193675a6d11
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/matrix-org/synapse-s3-storage-provider/compare/v1.6.1...v1.7.0

Changelog: https://github.com/matrix-org/synapse-s3-storage-provider/releases/tag/v1.7.0
---
 .../matrix-synapse-unwrapped/plugins/s3-storage-provider.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/s3-storage-provider.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/s3-storage-provider.nix
index 5a8519b6929a..f0108cfafbd7 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/s3-storage-provider.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/s3-storage-provider.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "matrix-synapse-s3-storage-provider";
-  version = "1.6.1";
+  version = "1.7.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "synapse-s3-storage-provider";
     tag = "v${version}";
-    hash = "sha256-vRDjN9BDp7Rta/F91OVEH8FWyiwxR67PQSqBCs3bDkM=";
+    hash = "sha256-QeSzaxUQdwCiA4Mvc8ZQMFjyRFKcLRb8dQXykI5AFD4=";
   };
 
   postPatch = ''
