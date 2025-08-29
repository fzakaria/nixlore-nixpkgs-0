From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/ma/makeself/package.nix
Date: Fri, 29 Aug 2025 14:09:26 +0000
Message-ID: <438276.patch.8f9cbdf54254@nixpkgs.nixlore.dev>
In-Reply-To: <438276@nixpkgs.nixlore.dev>
References: <438276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438276/commits/8f9cbdf5425429eb908261388f68fa05bf855d6d
X-GitHub-Login: martonivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/makeself/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/makeself/package.nix b/pkgs/by-name/ma/makeself/package.nix
index 14336616f804..3c329f6fc0cd 100644
--- a/pkgs/by-name/ma/makeself/package.nix
+++ b/pkgs/by-name/ma/makeself/package.nix
@@ -9,8 +9,8 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "2.5.0";
   pname = "makeself";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "megastep";
