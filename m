From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rust-addr2line: 0.25.0 -> 0.26.0
Date: Fri, 06 Mar 2026 13:25:49 +0000
Message-ID: <497221.patch.3092d4aa4867@nixpkgs.nixlore.dev>
In-Reply-To: <497221@nixpkgs.nixlore.dev>
References: <497221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497221/commits/3092d4aa48679cd9a16d8df523ef7d1a7d2e0d14
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-addr2line/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rust-addr2line/package.nix b/pkgs/by-name/ru/rust-addr2line/package.nix
index 7017045781a8..080efe047c50 100644
--- a/pkgs/by-name/ru/rust-addr2line/package.nix
+++ b/pkgs/by-name/ru/rust-addr2line/package.nix
@@ -8,18 +8,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rust-addr2line";
-  version = "0.25.0";
+  version = "0.26.0";
 
   src = fetchFromGitHub {
     owner = "gimli-rs";
     repo = "addr2line";
     tag = version;
-    hash = "sha256-1kjFrDHfvGdU5FfSaLE+EFN83XjF0iSpydwsucjV7NQ=";
+    hash = "sha256-+GrX5/AgKlU0rNIKkt4XAQFab6G6F4DN4Qkol8Jd5DQ=";
   };
 
   cargoBuildFlags = "--bin addr2line --features bin";
 
-  cargoHash = "sha256-IJ+hZ36QL5Awq4vI+ajTTHwbRU4paG+bnB/TZU9bCCk=";
+  cargoHash = "sha256-aC69kyyMNwifIsjRPCgKxqguKtU7zSN8Mn9tChXykNo=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
