From: "parth" <parth@mehrotra.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lockbook: 26.6.1 -> 26.10.22
Date: Thu, 29 Oct 2026 16:35:38 +0000
Message-ID: <580584.patch.b45ec4c96d2a@nixpkgs.nixlore.dev>
In-Reply-To: <580584@nixpkgs.nixlore.dev>
References: <580584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580584/commits/b45ec4c96d2a6142406de85f5a9047287dc8d3ac
X-GitHub-Login: Parth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lockbook/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/lockbook/package.nix b/pkgs/by-name/lo/lockbook/package.nix
index 84e6dec01c4d..8d84f075efbe 100644
--- a/pkgs/by-name/lo/lockbook/package.nix
+++ b/pkgs/by-name/lo/lockbook/package.nix
@@ -12,16 +12,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lockbook";
-  version = "26.6.1";
+  version = "26.10.22";
 
   src = fetchFromGitHub {
     owner = "lockbook";
     repo = "lockbook";
     tag = finalAttrs.version;
-    hash = "sha256-+r5WsaqQr6NlQNWDTQf/tvCh6P5LpFFyyLMTIZw9yis=";
+    hash = "sha256-o9+BqGXrQVtXTgYvDjR77CZpOZUym1QlFDw66/ekb1o=";
   };
 
-  cargoHash = "sha256-ybAcG7sCEwZC6FxWx2KhHd1HkhK8wwkGeeLoI/KOXKU=";
+  cargoHash = "sha256-ybZ5ybbSmaAVbr/QHcnSGzfeLkXRby6u/0+Y2CbkcZQ=";
 
   doCheck = false; # there are no cli tests
   cargoBuildFlags = [
