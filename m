From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.argparse-manpage: 4.7 -> 4.8
Date: Wed, 14 Oct 2026 12:46:05 +0000
Message-ID: <573998.patch.43845b52f5ad@nixpkgs.nixlore.dev>
In-Reply-To: <573998@nixpkgs.nixlore.dev>
References: <573998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573998/commits/43845b52f5ad3f6b35cce70ecb0a18c59fb110e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/argparse-manpage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/argparse-manpage/default.nix b/pkgs/development/python-modules/argparse-manpage/default.nix
index f7eb657af2f6..3aca9f7b8ec3 100644
--- a/pkgs/development/python-modules/argparse-manpage/default.nix
+++ b/pkgs/development/python-modules/argparse-manpage/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "argparse-manpage";
-  version = "4.7";
+  version = "4.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "praiskup";
     repo = "argparse-manpage";
     tag = "v${version}";
-    hash = "sha256-nonC0oK3T/8+gSa0lRaCf2wvvXoRBPP8b1jioNmW4qI=";
+    hash = "sha256-lbxw9u5u1F8ppAz1iiBwQsu887BBWhhQaeb20mmX1aQ=";
   };
 
   nativeBuildInputs = [
