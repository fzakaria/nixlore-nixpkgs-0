From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] justify: fix version scheme
Date: Sat, 25 Jul 2026 23:49:31 +0000
Message-ID: <545792.patch.8d831c778ef7@nixpkgs.nixlore.dev>
In-Reply-To: <545792@nixpkgs.nixlore.dev>
References: <545792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545792/commits/8d831c778ef7a3e42295daacfef92e3b88939685
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/justify/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ju/justify/package.nix b/pkgs/by-name/ju/justify/package.nix
index a2f729f595bd..1816dcc92f8b 100644
--- a/pkgs/by-name/ju/justify/package.nix
+++ b/pkgs/by-name/ju/justify/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "justify";
-  version = "unstable-2022-03-19";
+  version = "0-unstable-2022-03-19";
 
   src = fetchFromGitea {
     domain = "tildegit.org";
