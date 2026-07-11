From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliflux: 1.10.0 -> 1.9.2
Date: Sat, 11 Jul 2026 20:17:03 +0000
Message-ID: <540845.patch.a0d4ff158bb4@nixpkgs.nixlore.dev>
In-Reply-To: <540845@nixpkgs.nixlore.dev>
References: <540845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540845/commits/a0d4ff158bb489f078b2dc047a79dc5afe19cbfc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliflux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cliflux/package.nix b/pkgs/by-name/cl/cliflux/package.nix
index ab09017374b0..02a221b6b21b 100644
--- a/pkgs/by-name/cl/cliflux/package.nix
+++ b/pkgs/by-name/cl/cliflux/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cliflux";
-  version = "1.10.0";
+  version = "1.9.2";
 
   src = fetchFromCodeberg {
     owner = "spencerwi";
     repo = "cliflux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fzuqgzBVnVIOcRplDKLBskhX9PlMA9LM0f3MnLqzyhk=";
+    hash = "sha256-xHGbj9bMsyH2pDgDgvZp/N9JI3z6KzkLQVs8Hx/hNf8=";
   };
 
-  cargoHash = "sha256-gAfN3kO5wrZ8usKv4C97LT+BAEu9ZD8ZP/GOCrWC7Nk=";
+  cargoHash = "sha256-c5jmf9ci095zUq/DRCDxuv8YuhGT8/SdeZP/Io5xOos=";
 
   nativeBuildInputs = [
     pkg-config
