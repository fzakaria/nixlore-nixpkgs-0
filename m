From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfv: 3.2.0 -> 3.2.0.dev0
Date: Tue, 26 May 2026 04:08:26 +0000
Message-ID: <524302.patch.83daf41fb89b@nixpkgs.nixlore.dev>
In-Reply-To: <524302@nixpkgs.nixlore.dev>
References: <524302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524302/commits/83daf41fb89bf19bb585e18002a2c7169907c22c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cf/cfv/package.nix b/pkgs/by-name/cf/cfv/package.nix
index 68d455265510..958b8252e46d 100644
--- a/pkgs/by-name/cf/cfv/package.nix
+++ b/pkgs/by-name/cf/cfv/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "cfv";
-  version = "3.2.0";
+  version = "3.2.0.dev0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cfv-project";
     repo = "cfv";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-vKlnW6Z0Rg2bptU5fxIKDaOY2b+WY/fgaYZQu5tBU44=";
+    sha256 = "sha256-2ESNQJZ3oKSf/xa1PsUd5lQN8CMdfR6cjB9CcAtkvBY=";
   };
 
   build-system = with python3.pkgs; [
