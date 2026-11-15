From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.skim: 0.31.0 -> 0.32.0
Date: Sun, 15 Nov 2026 16:59:44 +0000
Message-ID: <588668.patch.8dec2d453b1f@nixpkgs.nixlore.dev>
In-Reply-To: <588668@nixpkgs.nixlore.dev>
References: <588668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588668/commits/8dec2d453b1fa1beff2e349c9b3b8a8a37c302d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/plugins/skim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nushell/plugins/skim/package.nix b/pkgs/by-name/nu/nushell/plugins/skim/package.nix
index 7d04eb7f07a9..c936cbd77ff6 100644
--- a/pkgs/by-name/nu/nushell/plugins/skim/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/skim/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_skim";
-  version = "0.31.0";
+  version = "0.32.0";
 
   src = fetchFromGitHub {
     owner = "idanarye";
     repo = "nu_plugin_skim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l8E3CH5KXfGuCj/vTp7fSRcbaLxksafzndm1JUiyLB4=";
+    hash = "sha256-FYA34MmRW5UyhwHe3ODkMtGTrTTZhYdI1jAHvGmWPQw=";
   };
 
-  cargoHash = "sha256-pdwxYnUS4y/CCctCW2Sav09qYz6AwiX7+CXiw5WtlDE=";
+  cargoHash = "sha256-bC87fTJXiz7avteNS83iITXgNsx453zhNpPj4ANYvbM=";
 
   nativeBuildInputs = lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
 
