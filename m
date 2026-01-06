From: "Philipp Schuster" <philipp.schuster@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: add maintainer phip1611
Date: Tue, 06 Jan 2026 09:11:50 +0000
Message-ID: <477390.patch.f0b5369f2897@nixpkgs.nixlore.dev>
In-Reply-To: <477390@nixpkgs.nixlore.dev>
References: <477390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477390/commits/f0b5369f28972e6d20fd43bc2fd4c399af71bf99
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to help keep libvirt updated, as it is often quite behind.
I work actively with libvirt as part of my virtualization work at
Cyberus Technology.

[0] https://github.com/cloud-hypervisor/cloud-hypervisor/pull/7487

Signed-off-by: Philipp Schuster <philipp.schuster@cyberus-technology.de>
---
 pkgs/by-name/li/libvirt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index 4db2a2fb9988..dc519081c2c7 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -413,6 +413,7 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       fpletz
       lovesegfault
+      phip1611
     ];
   };
 }
