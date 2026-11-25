From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enpass-cli: 1.14.0 -> 1.14.1
Date: Wed, 25 Nov 2026 21:31:53 +0000
Message-ID: <593301.patch.d62e0f97a9fb@nixpkgs.nixlore.dev>
In-Reply-To: <593301@nixpkgs.nixlore.dev>
References: <593301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593301/commits/d62e0f97a9fb8723091616b0bab7db6de61ee907
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enpass-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/enpass-cli/package.nix b/pkgs/by-name/en/enpass-cli/package.nix
index c88c87a9f5e1..2bc27c50b85a 100644
--- a/pkgs/by-name/en/enpass-cli/package.nix
+++ b/pkgs/by-name/en/enpass-cli/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "enpass-cli";
-  version = "1.14.0";
+  version = "1.14.1";
 
   src = fetchFromGitHub {
     owner = "HazCod";
     repo = "enpass-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cVPPBuluUvPnPAlF+OEMYOOTSdPGbJmI1iSRlYqveFQ=";
+    hash = "sha256-Do2PP5rnWBk43W7H1pKcjjKH2OHx/jJm5yGmRNAzPb0=";
   };
 
   vendorHash = "sha256-U9tnzok21yCFPDZprsvqq0NaO07qPS0L+IgVtF2hpvM=";
