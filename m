From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cobang: 2.11.1 -> 2.13.0
Date: Sat, 05 Dec 2026 15:53:45 +0000
Message-ID: <597987.patch.170ebd5d25f9@nixpkgs.nixlore.dev>
In-Reply-To: <597987@nixpkgs.nixlore.dev>
References: <597987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597987/commits/170ebd5d25f9c48927a675850f2eff354cedbf69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cobang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cobang/package.nix b/pkgs/by-name/co/cobang/package.nix
index aae5135fe72e..6bfe6fae0eeb 100644
--- a/pkgs/by-name/co/cobang/package.nix
+++ b/pkgs/by-name/co/cobang/package.nix
@@ -18,14 +18,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cobang";
-  version = "2.11.1";
+  version = "2.13.0";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "hongquan";
     repo = "CoBang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NfcXuDFgWhafOII+gCmgVL41ItwcIeF8LKG9U8VBSM4=";
+    hash = "sha256-bjBuwCj7ws+VRBTGD7tE4Z8z82v/KwMtvewC8mfuG9s=";
   };
 
   nativeBuildInputs = [
