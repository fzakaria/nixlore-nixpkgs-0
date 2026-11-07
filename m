From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hath-rust: 1.18.0 -> 1.19.0
Date: Sat, 07 Nov 2026 07:29:42 +0000
Message-ID: <584319.patch.d99b598ef16c@nixpkgs.nixlore.dev>
In-Reply-To: <584319@nixpkgs.nixlore.dev>
References: <584319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584319/commits/d99b598ef16cb34eafa35330278e39fc1549d3f7
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/james58899/hath-rust/releases/tag/v1.19.0
---
 pkgs/by-name/ha/hath-rust/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/hath-rust/package.nix b/pkgs/by-name/ha/hath-rust/package.nix
index 765fb2dc73b2..9ea67050f138 100644
--- a/pkgs/by-name/ha/hath-rust/package.nix
+++ b/pkgs/by-name/ha/hath-rust/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hath-rust";
-  version = "1.18.0";
+  version = "1.19.0";
 
   src = fetchFromGitHub {
     owner = "james58899";
     repo = "hath-rust";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jU9JEkF4nfk+xXGSHQfGKSYKFJWD5G3qNbcAgydI0fA=";
+    hash = "sha256-WPGQOLSRDVQHnhEHaiVJLEtZVhckHDldIJKCTpy0LQY=";
   };
 
-  cargoHash = "sha256-goEeP/a/UfTsb/0yHgOWaY6dAakKMycl4vddYearTeM=";
+  cargoHash = "sha256-gC3Ca0Db/zZtMJO08VuRLMm4EGNcs6HF++b5tlaON2g=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
