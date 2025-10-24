From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] img2pdf: add maintainer iedame
Date: Fri, 24 Oct 2025 05:05:13 +0000
Message-ID: <455123.patch.a6bb782c220a@nixpkgs.nixlore.dev>
In-Reply-To: <455123@nixpkgs.nixlore.dev>
References: <455123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455123/commits/a6bb782c220ad5710cc6b48db28fef1f6b87e067
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/img2pdf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/img2pdf/default.nix b/pkgs/development/python-modules/img2pdf/default.nix
index 29b055ba916a..09450c1e77db 100644
--- a/pkgs/development/python-modules/img2pdf/default.nix
+++ b/pkgs/development/python-modules/img2pdf/default.nix
@@ -103,6 +103,7 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [
       veprbl
       dotlambda
+      iedame
     ];
   };
 }
