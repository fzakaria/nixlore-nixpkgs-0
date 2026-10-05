From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wiiuse: rename to lowercase
Date: Mon, 05 Oct 2026 13:48:09 +0000
Message-ID: <570520.patch.d33644e6243d@nixpkgs.nixlore.dev>
In-Reply-To: <570520@nixpkgs.nixlore.dev>
References: <570520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570520/commits/d33644e6243d431582491f91a4ac19f71eda8d37
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiiuse/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wiiuse/package.nix b/pkgs/by-name/wi/wiiuse/package.nix
index e0a3a95aaa08..fdae0cbe3331 100644
--- a/pkgs/by-name/wi/wiiuse/package.nix
+++ b/pkgs/by-name/wi/wiiuse/package.nix
@@ -7,7 +7,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
 
-  pname = "WiiUse";
+  pname = "wiiuse";
   version = "0.15.7";
 
   src = fetchFromGitHub {
