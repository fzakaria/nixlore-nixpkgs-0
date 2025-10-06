From: "Cees de Groot" <cg@cdegroot.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Add trailing comma
Date: Mon, 06 Oct 2025 14:09:01 +0000
Message-ID: <449150.patch.2e15a44bdf57@nixpkgs.nixlore.dev>
In-Reply-To: <449150@nixpkgs.nixlore.dev>
References: <449150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449150/commits/2e15a44bdf570f57bcc8700f9e938314af2487da
X-GitHub-Login: cdegroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvirt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index e8d496951415..b16ac1c2dd23 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -76,7 +76,7 @@
   enableZfs ? stdenv.hostPlatform.isLinux,
   zfs,
   enableLvm2 ? stdenv.hostPlatform.isLinux,
-  lvm2
+  lvm2,
 }:
 
 let
