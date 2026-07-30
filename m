From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] nixos-build-vms: set pname and version
Date: Thu, 30 Jul 2026 22:39:38 +0000
Message-ID: <547573.patch.4b309135ab26@nixpkgs.nixlore.dev>
In-Reply-To: <547573@nixpkgs.nixlore.dev>
References: <547573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547573/commits/4b309135ab26e150db4679bcd1f5eea6c644e294
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-build-vms/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-build-vms/package.nix b/pkgs/by-name/ni/nixos-build-vms/package.nix
index 0de2fe24c7f1..9566848c2cf1 100644
--- a/pkgs/by-name/ni/nixos-build-vms/package.nix
+++ b/pkgs/by-name/ni/nixos-build-vms/package.nix
@@ -2,9 +2,11 @@
   replaceVarsWith,
   runtimeShell,
   installShellFiles,
+  lib,
 }:
 replaceVarsWith {
-  name = "nixos-build-vms";
+  pname = "nixos-build-vms";
+  version = lib.trivial.release;
 
   src = ./nixos-build-vms.sh;
 
