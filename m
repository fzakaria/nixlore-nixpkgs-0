From: "Renna Z." <is@renna.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] launchnext: 2.3.0 -> 2.4.0
Date: Wed, 18 Mar 2026 20:18:26 +0000
Message-ID: <501132.patch.46a07340bfed@nixpkgs.nixlore.dev>
In-Reply-To: <501132@nixpkgs.nixlore.dev>
References: <501132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501132/commits/46a07340bfed7df7369a664e144a90fa5cf0ba4b
X-GitHub-Login: Renna42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/launchnext/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/launchnext/package.nix b/pkgs/by-name/la/launchnext/package.nix
index 828825b14e77..35379524a90f 100644
--- a/pkgs/by-name/la/launchnext/package.nix
+++ b/pkgs/by-name/la/launchnext/package.nix
@@ -6,11 +6,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "launchnext";
-  version = "2.3.0";
+  version = "2.4.0";
 
   src = fetchzip {
     url = "https://github.com/RoversX/LaunchNext/releases/download/${finalAttrs.version}/LaunchNext${finalAttrs.version}.zip";
-    hash = "sha256-gdfSkBWLXd1N17ruVlRs77q3VMX2nfmAYitPOVnDe3k=";
+    hash = "sha256-o52vYFr2j3AtFOpTyZ4jBnPhpfRGjyBXp5ZM4hlXqvU=";
     stripRoot = false;
   };
 
