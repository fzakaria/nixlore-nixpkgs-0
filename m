From: "veyndan" <veyndan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuist: 4.53.4 -> 4.79.7
Date: Mon, 29 Sep 2025 16:42:45 +0000
Message-ID: <447229.patch.aad90093145c@nixpkgs.nixlore.dev>
In-Reply-To: <447229@nixpkgs.nixlore.dev>
References: <447229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447229/commits/aad90093145c8c3afa1e9d20b88b04b4bf2bd7c2
X-GitHub-Login: veyndan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tuist/tuist/compare/4.53.4...4.79.7

Changelog: https://github.com/tuist/tuist/releases/tag/4.79.7
---
 pkgs/by-name/tu/tuist/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tuist/package.nix b/pkgs/by-name/tu/tuist/package.nix
index 44a9edf5f70c..84e89aeefab9 100644
--- a/pkgs/by-name/tu/tuist/package.nix
+++ b/pkgs/by-name/tu/tuist/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tuist";
-  version = "4.53.4";
+  version = "4.79.7";
 
   src = fetchurl {
     url = "https://github.com/tuist/tuist/releases/download/${finalAttrs.version}/tuist.zip";
-    hash = "sha256-4YQY94/uWh/H4cCzhdQ3KxIh19D8mmUCCDKMF8ZwA4E=";
+    hash = "sha256-afZToryR7SXLlS/MKFuQFoBv2JQAaF4bHvEk5tO6xiw=";
   };
 
   dontUnpack = true;
