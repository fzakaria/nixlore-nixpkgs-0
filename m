From: "noewaeda" <halfsine@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kernel: Fix misleading description on enable option
Date: Sun, 27 Sep 2026 19:44:19 +0000
Message-ID: <567613.patch.a64dd642f1f6@nixpkgs.nixlore.dev>
In-Reply-To: <567613@nixpkgs.nixlore.dev>
References: <567613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567613/commits/a64dd642f1f6af4ce8d3eeded594ca0563d7ba6a
X-GitHub-Login: noewaeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original description was misleading. I believe this is it was meant to say
---
 nixos/modules/system/boot/kernel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 93c9183bb796..1515a423ef95 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -48,7 +48,7 @@ in
 
   options = {
     boot.kernel.enable =
-      mkEnableOption "the Linux kernel. This is useful for systemd-like containers which do not require a kernel"
+      mkEnableOption "the Linux kernel. This is useful for systemd-like containers which already have a kernel installed"
       // {
         default = true;
       };
