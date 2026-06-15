From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxicloud: 0.6.0 -> 0.7.0
Date: Mon, 15 Jun 2026 21:33:30 +0000
Message-ID: <532090.patch.25ab2b5b94fe@nixpkgs.nixlore.dev>
In-Reply-To: <532090@nixpkgs.nixlore.dev>
References: <532090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532090/commits/25ab2b5b94fe18bdb4acdccc95fca7c50d0b3214
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxicloud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ox/oxicloud/package.nix b/pkgs/by-name/ox/oxicloud/package.nix
index 11a83e473327..72fa5699564c 100644
--- a/pkgs/by-name/ox/oxicloud/package.nix
+++ b/pkgs/by-name/ox/oxicloud/package.nix
@@ -8,7 +8,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxicloud";
-  version = "0.6.0";
+  version = "0.7.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "AtalayaLabs";
     repo = "OxiCloud";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7alpcK0KYg+ZusK2K7FPdQMLdPrawvL5wsfB6NpSXQw=";
+    hash = "sha256-8mPUH5oW7oMJFv4dR4kSy4qdG4BnOs+evW1HUuf0hB4=";
   };
 
-  cargoHash = "sha256-4gxpTCsS1W2CmRzdnRcsuRe+kr+TgG4hjkzdgihop5I=";
+  cargoHash = "sha256-1LnWrxZw6KeCh2xABIForBlYiQp3YXT/1pNN5obSH+s=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
