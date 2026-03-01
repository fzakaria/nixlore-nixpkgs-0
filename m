From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openpace: 1.1.3 -> 1.1.4
Date: Sun, 01 Mar 2026 21:48:58 +0000
Message-ID: <495621.patch.14fa8ccede16@nixpkgs.nixlore.dev>
In-Reply-To: <495621@nixpkgs.nixlore.dev>
References: <495621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495621/commits/14fa8ccede167b9978237cbf158137c8bfbf73df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openpace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openpace/package.nix b/pkgs/by-name/op/openpace/package.nix
index 0e0f7936924d..c71e1347de75 100644
--- a/pkgs/by-name/op/openpace/package.nix
+++ b/pkgs/by-name/op/openpace/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "openpace";
-  version = "1.1.3";
+  version = "1.1.4";
 
   src = fetchFromGitHub {
     owner = "frankmorgner";
     repo = "openpace";
     tag = finalAttrs.version;
-    hash = "sha256-KsgCTHvbqxNOcf9HWgXGxagpIjHEcQ5Kryjq71F8XRk=";
+    hash = "sha256-S3YlVeovjcew72nrydBhd1A1scpk5tSw3CPIKm4aBaU=";
   };
 
   nativeBuildInputs = [
