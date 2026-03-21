From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] mcl-cpp-utility-lib: update pname to match attr name
Date: Sat, 21 Mar 2026 14:26:34 +0000
Message-ID: <501957.patch.b175a7cf89b5@nixpkgs.nixlore.dev>
In-Reply-To: <501957@nixpkgs.nixlore.dev>
References: <501957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501957/commits/b175a7cf89b5ab44fb238eadbb724fd4b27e94f6
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/mc/mcl-cpp-utility-lib/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mc/mcl-cpp-utility-lib/package.nix b/pkgs/by-name/mc/mcl-cpp-utility-lib/package.nix
index eb4dc2b4c6c8..5e4f745dbfbd 100644
--- a/pkgs/by-name/mc/mcl-cpp-utility-lib/package.nix
+++ b/pkgs/by-name/mc/mcl-cpp-utility-lib/package.nix
@@ -8,7 +8,7 @@
   catch2_3,
 }:
 stdenv.mkDerivation (finalAttrs: {
-  pname = "mcl";
+  pname = "mcl-cpp-utility-lib";
   version = "0.1.14";
 
   src = fetchFromGitHub {
