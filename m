From: =?utf-8?q?Markus_J=C3=B6rg?= <markus-joerg@hotmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zettlr: add maj0e to maintainers
Date: Tue, 20 Jan 2026 22:36:00 +0000
Message-ID: <482097.patch.9dc3ddd45d9a@nixpkgs.nixlore.dev>
In-Reply-To: <482097@nixpkgs.nixlore.dev>
References: <482097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482097/commits/9dc3ddd45d9a4f8f80c3b7f5fb38030cf1ebe817
X-GitHub-Login: maj0e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zettlr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ze/zettlr/package.nix b/pkgs/by-name/ze/zettlr/package.nix
index f4e10ba73eed..403e9b637599 100644
--- a/pkgs/by-name/ze/zettlr/package.nix
+++ b/pkgs/by-name/ze/zettlr/package.nix
@@ -41,6 +41,7 @@ appimageTools.wrapType2 rec {
     description = "Markdown editor for writing academic texts and taking notes";
     homepage = "https://www.zettlr.com";
     platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ maj0e ];
     license = lib.licenses.gpl3;
     mainProgram = "zettlr";
   };
