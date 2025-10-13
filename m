From: "Yureka" <gh@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "matrix-synapse-plugins.matrix-synapse-s3-storage-provider: 1.5.0 -> 1.6.0"
Date: Mon, 13 Oct 2025 11:45:53 +0000
Message-ID: <451647.patch.9cd6680a65c7@nixpkgs.nixlore.dev>
In-Reply-To: <451647@nixpkgs.nixlore.dev>
References: <451647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451647/commits/9cd6680a65c7a3450c1a65b70294da724549b798
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 1.6.0 only works together with matrix-synapse 1.140
---
 .../matrix-synapse-unwrapped/plugins/s3-storage-provider.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/s3-storage-provider.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/s3-storage-provider.nix
index 92d8bee1050a..20fae6d26a83 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/s3-storage-provider.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/s3-storage-provider.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "matrix-synapse-s3-storage-provider";
-  version = "1.6.0";
+  version = "1.5.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "matrix-org";
     repo = "synapse-s3-storage-provider";
     rev = "refs/tags/v${version}";
-    hash = "sha256-aeacw6Fpv4zFhZI4LdsJiV2pcOAMv3aV5CicnwYRxw8=";
+    hash = "sha256-Nv8NkzOcUDX17N7Lyx/NT1vXztiRNaTYIAWNPHxgxJ4=";
   };
 
   postPatch = ''
