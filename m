From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solana-agave: 4.0.3 -> 4.2.0
Date: Wed, 20 May 2026 14:39:28 +0000
Message-ID: <522254.patch.28e986dd740e@nixpkgs.nixlore.dev>
In-Reply-To: <522254@nixpkgs.nixlore.dev>
References: <522254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522254/commits/28e986dd740eabe9c44193b8627b5c87997dac50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solana-agave/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solana-agave/package.nix b/pkgs/by-name/so/solana-agave/package.nix
index c77197951cc4..05d09a562e57 100644
--- a/pkgs/by-name/so/solana-agave/package.nix
+++ b/pkgs/by-name/so/solana-agave/package.nix
@@ -23,16 +23,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "solana-agave";
-  version = "4.0.3";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "anza-xyz";
     repo = "agave";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lbkuywAuLeTIoe/5zbKmxCbnNcEx96BiX6ftNJHutZE=";
+    hash = "sha256-ZbC4RENDG9QmThv8yFKa4Zlh1eaFHgh/GLIHA0ecn7w=";
   };
 
-  cargoHash = "sha256-lQl8q0xMpXOmUirqL3Eyb4JcmYGSZK6pPMxQHOav9Zk=";
+  cargoHash = "sha256-lW5ufveAj1nqg2p5OLiPNwtnmEcxbXSda1LRLcWbeVQ=";
 
   nativeBuildInputs = [
     installShellFiles
