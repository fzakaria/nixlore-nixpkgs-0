From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] mksh: fix changelog link
Date: Wed, 29 Apr 2026 18:41:26 +0000
Message-ID: <514815.patch.9d9388f94b57@nixpkgs.nixlore.dev>
In-Reply-To: <514815@nixpkgs.nixlore.dev>
References: <514815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514815/commits/9d9388f94b5741b8cdb6756213014b565701ae37
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the website doesn't support HTTPS
---
 pkgs/by-name/mk/mksh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mk/mksh/package.nix b/pkgs/by-name/mk/mksh/package.nix
index cebf5527aec7..211be284035b 100644
--- a/pkgs/by-name/mk/mksh/package.nix
+++ b/pkgs/by-name/mk/mksh/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "http://www.mirbsd.org/mksh.htm";
-    changelog = "https://www.mirbsd.org/mksh.htm#clog";
+    changelog = "http://www.mirbsd.org/mksh.htm#clog";
     description = "MirBSD Korn Shell";
     mainProgram = "mksh";
     longDescription = ''
