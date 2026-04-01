From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm-tools: 1.245.1 -> 1.246.0
Date: Wed, 01 Apr 2026 00:45:43 +0000
Message-ID: <505508.patch.5736fb4ed68b@nixpkgs.nixlore.dev>
In-Reply-To: <505508@nixpkgs.nixlore.dev>
References: <505508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505508/commits/5736fb4ed68b41bde423fe233df75b626145bf4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasm-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasm-tools/package.nix b/pkgs/by-name/wa/wasm-tools/package.nix
index 124a474ab3ab..1b97dfc034a7 100644
--- a/pkgs/by-name/wa/wasm-tools/package.nix
+++ b/pkgs/by-name/wa/wasm-tools/package.nix
@@ -6,20 +6,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wasm-tools";
-  version = "1.245.1";
+  version = "1.246.0";
 
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = "wasm-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0x3RcGd8OB/XNvKnHihvc0DOnCqB3gxTQAxLK7HIWMI=";
+    hash = "sha256-QqRTGSsvcQ8r0aLNJqLkXYMOHp61FGc1e3ruQs6z5vo=";
     fetchSubmodules = true;
   };
 
   # Disable cargo-auditable until https://github.com/rust-secure-code/cargo-auditable/issues/124 is solved.
   auditable = false;
 
-  cargoHash = "sha256-5CIKmfa/hqR1Ge7reiTzyx0D4JMjBsxg2xqxzzZxl4s=";
+  cargoHash = "sha256-J4h7gM4Uw2amj5YdngpBjzl9+F26RrWBFGnIUeuQ4lY=";
   cargoBuildFlags = [
     "--package"
     "wasm-tools"
