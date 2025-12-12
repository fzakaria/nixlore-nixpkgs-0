From: "Uriel" <imurx@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slimevr: remove myself from maintainers
Date: Fri, 12 Dec 2025 17:52:59 +0000
Message-ID: <470206.patch.c340a2b8dcf7@nixpkgs.nixlore.dev>
In-Reply-To: <470206@nixpkgs.nixlore.dev>
References: <470206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470206/commits/c340a2b8dcf7bfbb872ed46e52a8a0ab839b49dd
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slimevr-server/package.nix | 1 -
 pkgs/by-name/sl/slimevr/package.nix        | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/by-name/sl/slimevr-server/package.nix b/pkgs/by-name/sl/slimevr-server/package.nix
index a76f64571162..55e3846a4855 100644
--- a/pkgs/by-name/sl/slimevr-server/package.nix
+++ b/pkgs/by-name/sl/slimevr-server/package.nix
@@ -96,7 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [
       gale-username
-      imurx
       loucass003
     ];
     platforms = with lib.platforms; darwin ++ linux;
diff --git a/pkgs/by-name/sl/slimevr/package.nix b/pkgs/by-name/sl/slimevr/package.nix
index 4e3884e4c405..1c9b6e87f278 100644
--- a/pkgs/by-name/sl/slimevr/package.nix
+++ b/pkgs/by-name/sl/slimevr/package.nix
@@ -144,7 +144,6 @@ rustPlatform.buildRustPackage rec {
     ];
     maintainers = with lib.maintainers; [
       gale-username
-      imurx
       loucass003
     ];
     platforms = with lib.platforms; darwin ++ linux;
