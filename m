From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-build-vms: add license
Date: Fri, 11 Sep 2026 04:56:14 +0000
Message-ID: <562138.patch.575a2efcfd6e@nixpkgs.nixlore.dev>
In-Reply-To: <562138@nixpkgs.nixlore.dev>
References: <562138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562138/commits/575a2efcfd6ead8f5467749b4cd42d97e63130cc
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-build-vms/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-build-vms/package.nix b/pkgs/by-name/ni/nixos-build-vms/package.nix
index 0de2fe24c7f1..93a469499f6f 100644
--- a/pkgs/by-name/ni/nixos-build-vms/package.nix
+++ b/pkgs/by-name/ni/nixos-build-vms/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   replaceVarsWith,
   runtimeShell,
   installShellFiles,
@@ -22,5 +23,8 @@ replaceVarsWith {
     installManPage ${./nixos-build-vms.8}
   '';
 
-  meta.mainProgram = "nixos-build-vms";
+  meta = {
+    mainProgram = "nixos-build-vms";
+    license = lib.licenses.mit;
+  };
 }
