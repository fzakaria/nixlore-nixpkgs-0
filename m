From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.unidata-blocks: 0.0.28 -> 18.0.0
Date: Wed, 28 Oct 2026 21:25:56 +0000
Message-ID: <580238.patch.86c2002c1678@nixpkgs.nixlore.dev>
In-Reply-To: <580238@nixpkgs.nixlore.dev>
References: <580238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580238/commits/86c2002c16789055c6f6d9cdb9e75bfa900714ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unidata-blocks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unidata-blocks/default.nix b/pkgs/development/python-modules/unidata-blocks/default.nix
index 4fdeabc5dc52..be49cafe332a 100644
--- a/pkgs/development/python-modules/unidata-blocks/default.nix
+++ b/pkgs/development/python-modules/unidata-blocks/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "unidata-blocks";
-  version = "0.0.28";
+  version = "18.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TakWolf";
     repo = "unidata-blocks";
     tag = finalAttrs.version;
-    hash = "sha256-gN/hoYrlSKFqctUyP24Y4UT8UDg3sPY5X33JxFZ7Y4c=";
+    hash = "sha256-N/7P+JxIx2wYsSL2SQmdzIWmBIHnSOKVh25oAO3QoHo=";
   };
 
   build-system = [ uv-build ];
