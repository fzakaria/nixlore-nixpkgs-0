From: "Philipp Schuster" <philipp.schuster@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cloud-hypervisor: add maintainer phip1611
Date: Tue, 06 Jan 2026 09:07:48 +0000
Message-ID: <477388.patch.79436314ad6a@nixpkgs.nixlore.dev>
In-Reply-To: <477388@nixpkgs.nixlore.dev>
References: <477388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477388/commits/79436314ad6a985384796cfc540ab336abac1236
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[0] https://github.com/cloud-hypervisor/cloud-hypervisor/pull/7487

On-behalf-of: SAP philipp.schuster@sap.com
Signed-off-by: Philipp Schuster <philipp.schuster@cyberus-technology.de>
---
 pkgs/by-name/cl/cloud-hypervisor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
index d5c66fe672b9..8a40f5ce020a 100644
--- a/pkgs/by-name/cl/cloud-hypervisor/package.nix
+++ b/pkgs/by-name/cl/cloud-hypervisor/package.nix
@@ -57,6 +57,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       offline
       qyliss
+      phip1611
     ];
     platforms = [
       "aarch64-linux"
