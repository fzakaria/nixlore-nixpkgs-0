From: "Roberto Bagnara" <roberto.bagnara@bugseng.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ppl: use canonical homepage
Date: Fri, 06 Nov 2026 14:39:30 +0000
Message-ID: <584037.patch.2554cc0feb73@nixpkgs.nixlore.dev>
In-Reply-To: <584037@nixpkgs.nixlore.dev>
References: <584037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584037/commits/2554cc0feb732e3bd95c8b642ab1dcb3b46574a3
X-GitHub-Login: RobertoBagnara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set the PPL homepage to https://bugseng.com/ppl. The old homepage address will be retired.
---
 pkgs/by-name/pp/ppl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pp/ppl/package.nix b/pkgs/by-name/pp/ppl/package.nix
index 344eebad0d88..114a1f4f0320 100644
--- a/pkgs/by-name/pp/ppl/package.nix
+++ b/pkgs/by-name/pp/ppl/package.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation {
       version of the simplex algorithm.
     '';
 
-    homepage = "http://bugseng.com/products/ppl/";
+    homepage = "https://bugseng.com/ppl";
 
     license = lib.licenses.gpl3Plus;
 
