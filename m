From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unstructured-api: add python-iso639 dependency
Date: Tue, 11 Nov 2025 21:25:06 +0000
Message-ID: <460774.patch.6f3051f5d080@nixpkgs.nixlore.dev>
In-Reply-To: <460774@nixpkgs.nixlore.dev>
References: <460774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460774/commits/6f3051f5d080d7739ab8cc8d5e71e995b2993b50
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unstructured-api/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unstructured-api/package.nix b/pkgs/by-name/un/unstructured-api/package.nix
index 6e996053ba4e..28cef6409579 100644
--- a/pkgs/by-name/un/unstructured-api/package.nix
+++ b/pkgs/by-name/un/unstructured-api/package.nix
@@ -101,7 +101,7 @@ let
       pypdfium2
       python-dateutil
       python-docx
-      # python-iso639
+      python-iso639
       python-magic
       python-multipart
       # python-oxmsg
