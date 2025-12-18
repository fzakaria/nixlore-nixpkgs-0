From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] taradino: 20251031 -> 20251222
Date: Thu, 18 Dec 2025 19:00:49 +0000
Message-ID: <472133.patch.28c10ac22bbe@nixpkgs.nixlore.dev>
In-Reply-To: <472133@nixpkgs.nixlore.dev>
References: <472133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472133/commits/28c10ac22bbe48f6347adc7f8ec35275b56ca72a
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/ta/taradino/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/taradino/package.nix b/pkgs/by-name/ta/taradino/package.nix
index 3816f22749f1..a6c749717895 100644
--- a/pkgs/by-name/ta/taradino/package.nix
+++ b/pkgs/by-name/ta/taradino/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "taradino" + lib.optionalString buildShareware "-shareware";
-  version = "20251031";
+  version = "20251222";
 
   src = fetchFromGitHub {
     owner = "fabiangreffrath";
     repo = "taradino";
     tag = finalAttrs.version;
-    hash = "sha256-Z3yAT4CxZIQ63F6G7ZUAdz2VK+8dcv6WHyQJ8Pmz4Zk=";
+    hash = "sha256-nB6FNET9OCgK7xqku5gaXfuaIIhYPj8Lo03gINCZSFI=";
   };
 
   strictDeps = true;
