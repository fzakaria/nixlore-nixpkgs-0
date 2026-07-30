From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] nixos-enter: set pname and version
Date: Thu, 30 Jul 2026 22:39:36 +0000
Message-ID: <547573.patch.27ffce9d5739@nixpkgs.nixlore.dev>
In-Reply-To: <547573@nixpkgs.nixlore.dev>
References: <547573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547573/commits/27ffce9d573933f2931e7061e6e2cea00ca1797d
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-enter/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-enter/package.nix b/pkgs/by-name/ni/nixos-enter/package.nix
index 4839b3a34053..44dd978d4fd8 100644
--- a/pkgs/by-name/ni/nixos-enter/package.nix
+++ b/pkgs/by-name/ni/nixos-enter/package.nix
@@ -6,7 +6,8 @@
   util-linuxMinimal,
 }:
 replaceVarsWith {
-  name = "nixos-enter";
+  pname = "nixos-enter";
+  version = lib.trivial.release;
   src = ./nixos-enter.sh;
 
   replacements = {
