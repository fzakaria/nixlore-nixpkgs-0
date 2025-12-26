From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btop: 1.4.5 -> 1.4.6
Date: Fri, 26 Dec 2025 17:30:10 +0000
Message-ID: <474384.patch.0005fb136e9b@nixpkgs.nixlore.dev>
In-Reply-To: <474384@nixpkgs.nixlore.dev>
References: <474384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474384/commits/0005fb136e9b0cb0cbffebe859a648867370e372
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aristocratos/btop/releases/tag/v1.4.6
Diff: https://github.com/aristocratos/btop/compare/v1.4.5...v1.4.6
---
 pkgs/by-name/bt/btop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bt/btop/package.nix b/pkgs/by-name/bt/btop/package.nix
index 89a6d5ef271d..40daf894a3be 100644
--- a/pkgs/by-name/bt/btop/package.nix
+++ b/pkgs/by-name/bt/btop/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "btop";
-  version = "1.4.5";
+  version = "1.4.6";
 
   src = fetchFromGitHub {
     owner = "aristocratos";
     repo = "btop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZLT+Hc1rvBFyhey+imbgGzSH/QaVxIh/jvDKVSmDrA0=";
+    hash = "sha256-h472rcXzpBkPYAEy9JaVlanaavaz0WcdkhmwsVdDRdo=";
   };
 
   nativeBuildInputs = [
