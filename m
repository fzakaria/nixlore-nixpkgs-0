From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/35] python3Packages.minichain: fix homepage
Date: Fri, 25 Sep 2026 22:02:51 +0000
Message-ID: <566979.patch.65a889f6ed44@nixpkgs.nixlore.dev>
In-Reply-To: <566979@nixpkgs.nixlore.dev>
References: <566979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566979/commits/65a889f6ed44529e0324921f8c5343691dece9a1
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/minichain/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/minichain/default.nix b/pkgs/development/python-modules/minichain/default.nix
index 58475976b568..d651e9587a2f 100644
--- a/pkgs/development/python-modules/minichain/default.nix
+++ b/pkgs/development/python-modules/minichain/default.nix
@@ -63,7 +63,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Tiny library for coding with large language models";
-    homepage = "https://srush-minichain.hf.space";
+    homepage = "https://github.com/srush/MiniChain";
     changelog = "https://github.com/srush/MiniChain/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ samuela ];
