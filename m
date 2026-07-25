From: "vksarchy" <vks@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] risp: enable __structuredAttrs and fix trailing newline
Date: Sat, 25 Jul 2026 11:12:59 +0000
Message-ID: <545571.patch.c9e0d28053a3@nixpkgs.nixlore.dev>
In-Reply-To: <545571@nixpkgs.nixlore.dev>
References: <545571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545571/commits/c9e0d28053a3b2950aba80b87972ac6b3097c067
X-GitHub-Login: vksarchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/risp/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/risp/package.nix b/pkgs/by-name/ri/risp/package.nix
index e5918147a0d8..1e4e4fa03b2e 100644
--- a/pkgs/by-name/ri/risp/package.nix
+++ b/pkgs/by-name/ri/risp/package.nix
@@ -8,6 +8,7 @@ python3Packages.buildPythonApplication rec {
   pname = "risp";
   version = "0.1.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "vksarchy";
@@ -46,4 +47,4 @@ python3Packages.buildPythonApplication rec {
     platforms = lib.platforms.unix;
     maintainers = [ ];
   };
-}
\ No newline at end of file
+}
