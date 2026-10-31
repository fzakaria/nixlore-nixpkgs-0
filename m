From: "parth" <parth@mehrotra.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lockbook: 26.6.1 -> 26.10.30
Date: Sat, 31 Oct 2026 18:46:54 +0000
Message-ID: <581491.patch.a2febd0c388d@nixpkgs.nixlore.dev>
In-Reply-To: <581491@nixpkgs.nixlore.dev>
References: <581491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581491/commits/a2febd0c388d1b30ebc69e597f0f4aea8af8f7f9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 72341052a2c9e9107a0e823292affabb57bc2832)
---
 pkgs/by-name/lo/lockbook/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/lockbook/package.nix b/pkgs/by-name/lo/lockbook/package.nix
index 84e6dec01c4d..e609b08a42bc 100644
--- a/pkgs/by-name/lo/lockbook/package.nix
+++ b/pkgs/by-name/lo/lockbook/package.nix
@@ -12,16 +12,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lockbook";
-  version = "26.6.1";
+  version = "26.10.30";
 
   src = fetchFromGitHub {
     owner = "lockbook";
     repo = "lockbook";
     tag = finalAttrs.version;
-    hash = "sha256-+r5WsaqQr6NlQNWDTQf/tvCh6P5LpFFyyLMTIZw9yis=";
+    hash = "sha256-97zEZcZocX/NkeNx1gg9ZDyhKUd0eqZ+NGohAjPccJk=";
   };
 
-  cargoHash = "sha256-ybAcG7sCEwZC6FxWx2KhHd1HkhK8wwkGeeLoI/KOXKU=";
+  cargoHash = "sha256-8WuXXfFff6+Fu2xeR4QYClHUgXaO6uIZqE+0sTwF+VI=";
 
   doCheck = false; # there are no cli tests
   cargoBuildFlags = [
