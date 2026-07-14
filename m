From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-build-vms: set pname and version
Date: Tue, 14 Jul 2026 21:30:22 +0000
Message-ID: <541955.patch.4b309135ab26@nixpkgs.nixlore.dev>
In-Reply-To: <541955@nixpkgs.nixlore.dev>
References: <541955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541955/commits/4b309135ab26e150db4679bcd1f5eea6c644e294
X-GitHub-Login: notklea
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
 
