From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] Revert "nixos-build-vms: set pname and version"
Date: Thu, 30 Jul 2026 22:41:06 +0000
Message-ID: <547573.patch.0565f0ece9a4@nixpkgs.nixlore.dev>
In-Reply-To: <547573@nixpkgs.nixlore.dev>
References: <547573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547573/commits/0565f0ece9a4dec3ad1ca85297c61bdc1c97d9b6
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-build-vms/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-build-vms/package.nix b/pkgs/by-name/ni/nixos-build-vms/package.nix
index 9566848c2cf1..0de2fe24c7f1 100644
--- a/pkgs/by-name/ni/nixos-build-vms/package.nix
+++ b/pkgs/by-name/ni/nixos-build-vms/package.nix
@@ -2,11 +2,9 @@
   replaceVarsWith,
   runtimeShell,
   installShellFiles,
-  lib,
 }:
 replaceVarsWith {
-  pname = "nixos-build-vms";
-  version = lib.trivial.release;
+  name = "nixos-build-vms";
 
   src = ./nixos-build-vms.sh;
 
