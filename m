From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetuml: 3.9 -> 3.10
Date: Tue, 08 Sep 2026 20:13:23 +0000
Message-ID: <561406.patch.b295a5db9680@nixpkgs.nixlore.dev>
In-Reply-To: <561406@nixpkgs.nixlore.dev>
References: <561406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561406/commits/b295a5db968077cf2fcedce3962ab18775cd5bde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetuml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jetuml/package.nix b/pkgs/by-name/je/jetuml/package.nix
index d8958de00373..3cb78f1f61a5 100644
--- a/pkgs/by-name/je/jetuml/package.nix
+++ b/pkgs/by-name/je/jetuml/package.nix
@@ -14,11 +14,11 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "jetuml";
-  version = "3.9";
+  version = "3.10";
 
   src = fetchurl {
     url = "https://github.com/prmr/JetUML/releases/download/v${finalAttrs.version}/JetUML-${finalAttrs.version}.jar";
-    hash = "sha256-wACGbHeRQ5rXcuI1J3eTfQraWp8eWtkIAPo7BNGcFUU=";
+    hash = "sha256-X3mLfK06gQnZ9vzYX1CDw6r6krIuZU9DtujgcferxsM=";
   };
 
   dontUnpack = true;
