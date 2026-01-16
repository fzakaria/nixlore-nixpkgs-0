From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvdlfw-inspect: 0.2.2 -> 0.2
Date: Fri, 16 Jan 2026 12:40:13 +0000
Message-ID: <480684.patch.90b61da49f93@nixpkgs.nixlore.dev>
In-Reply-To: <480684@nixpkgs.nixlore.dev>
References: <480684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480684/commits/90b61da49f939f2fbf2bb857496b2639380f6224
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nvdlfw-inspect/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nvdlfw-inspect/default.nix b/pkgs/development/python-modules/nvdlfw-inspect/default.nix
index 21a9be48d090..ab513963425e 100644
--- a/pkgs/development/python-modules/nvdlfw-inspect/default.nix
+++ b/pkgs/development/python-modules/nvdlfw-inspect/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nvdlfw-inspect";
-  version = "0.2.2";
+  version = "0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
