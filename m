From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authentik: migrate to typescript 7
Date: Sun, 06 Sep 2026 12:51:45 +0000
Message-ID: <560533.patch.b51adaaf099f@nixpkgs.nixlore.dev>
In-Reply-To: <560533@nixpkgs.nixlore.dev>
References: <560533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560533/commits/b51adaaf099ff4d22a09d41c776ec2ead9345f56
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authentik/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index 6435ea996655..76499e757bb0 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -17,7 +17,7 @@
   perl,
   rustPlatform,
   go,
-  typescript_5,
+  typescript_7,
   makeSetupHook,
   writeShellScript,
 }:
@@ -102,7 +102,7 @@ let
     nativeBuildInputs = [
       nodejs
       openapi-generator-cli
-      typescript_5
+      typescript_7
     ];
 
     buildPhase = ''
