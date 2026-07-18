From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] nixos-option: set pname and version
Date: Sat, 18 Jul 2026 17:08:10 +0000
Message-ID: <543276.patch.53d8c7d36b97@nixpkgs.nixlore.dev>
In-Reply-To: <543276@nixpkgs.nixlore.dev>
References: <543276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543276/commits/53d8c7d36b9730f5c6b594d162ac2c4564c569a6
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-option/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-option/package.nix b/pkgs/by-name/ni/nixos-option/package.nix
index cd936c7380a6..fce09f3ff798 100644
--- a/pkgs/by-name/ni/nixos-option/package.nix
+++ b/pkgs/by-name/ni/nixos-option/package.nix
@@ -13,7 +13,8 @@
 }:
 
 stdenvNoCC.mkDerivation {
-  name = "nixos-option";
+  pname = "nixos-option";
+  version = lib.trivial.release;
 
   src = ./nixos-option.sh;
 
