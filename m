From: "Frederik Reiter" <kontakt@frederikreiter.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: update to v0.21.0
Date: Tue, 21 Apr 2026 12:19:58 +0000
Message-ID: <512071.patch.59bf7a291fe9@nixpkgs.nixlore.dev>
In-Reply-To: <512071@nixpkgs.nixlore.dev>
References: <512071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512071/commits/59bf7a291fe9f2bd120f9e6d2e8f560e27d4cecd
X-GitHub-Login: frereit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index f381d83230af..2d4aad492ec6 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -138,16 +138,16 @@ in
 goBuild (finalAttrs: {
   pname = "ollama";
   # don't forget to invalidate all hashes each update
-  version = "0.12.11";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "ollama";
     repo = "ollama";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o6jjn9VyLRwD1wFoUv8nNwf5QC6TOVipmMrcHtikNjI=";
+    hash = "sha256-DtrYopNtndQXq9Xjriw5Bqell9A8RHPOvgDF8BlKtdU=";
   };
 
-  vendorHash = "sha256-rKRRcwmon/3K2bN7iQaMap5yNYKMCZ7P0M1C2hv4IlQ=";
+  vendorHash = "sha256-80Z8hOxDWaRqbbJIqy65EfIJXh2iD2V3zMl/F2PBpGU=";
 
   env =
     lib.optionalAttrs enableRocm {
