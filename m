From: "Pignated" <91336649+Pignated@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] ufbt: change how package is described as pyproject
Date: Tue, 10 Mar 2026 01:22:20 +0000
Message-ID: <498413.patch.54286a49adc2@nixpkgs.nixlore.dev>
In-Reply-To: <498413@nixpkgs.nixlore.dev>
References: <498413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498413/commits/54286a49adc23dc747b6d199d391c442ba1c18a1
X-GitHub-Login: Pignated
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/uf/ufbt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
index 529d0d1b5563..22962f80b9d2 100644
--- a/pkgs/by-name/uf/ufbt/package.nix
+++ b/pkgs/by-name/uf/ufbt/package.nix
@@ -56,7 +56,7 @@ in
 python3Packages.buildPythonApplication rec {
   pname = "ufbt";
   version = "0.2.6";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
