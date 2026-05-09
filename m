From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfv: 3.2.0 -> 3.2.0.dev0
Date: Sat, 09 May 2026 15:12:13 +0000
Message-ID: <518417.patch.8548541ef9c1@nixpkgs.nixlore.dev>
In-Reply-To: <518417@nixpkgs.nixlore.dev>
References: <518417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518417/commits/8548541ef9c150a4b74c95473b38408e0367f381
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
