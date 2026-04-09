From: "Camilo Vera Vidales" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vim: add caverav as maintainer
Date: Thu, 09 Apr 2026 18:23:46 +0000
Message-ID: <508392.patch.98d0ff9405d0@nixpkgs.nixlore.dev>
In-Reply-To: <508392@nixpkgs.nixlore.dev>
References: <508392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508392/commits/98d0ff9405d0b1e105f161e5642042db229c6b49
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index e81228c74bba..863320871731 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -40,6 +40,7 @@ rec {
     homepage = "https://www.vim.org";
     license = lib.licenses.vim;
     maintainers = with lib.maintainers; [
+      caverav
       das_j
       equirosa
       philiptaron
