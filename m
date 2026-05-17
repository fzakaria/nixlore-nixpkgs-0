From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfv: 3.2.0 -> 3.2.0.dev0
Date: Sun, 17 May 2026 20:52:29 +0000
Message-ID: <521369.patch.a8bb4e049189@nixpkgs.nixlore.dev>
In-Reply-To: <521369@nixpkgs.nixlore.dev>
References: <521369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521369/commits/a8bb4e0491894b1b91122da5a5c22892d5ecc468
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
