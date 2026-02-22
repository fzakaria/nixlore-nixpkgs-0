From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sunshine: use hardware.uinput.enable
Date: Sun, 22 Feb 2026 19:47:57 +0000
Message-ID: <493109.patch.b0d4f07f60ce@nixpkgs.nixlore.dev>
In-Reply-To: <493109@nixpkgs.nixlore.dev>
References: <493109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493109/commits/b0d4f07f60ce9ba0eaf0af9f980758a624638d8e
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/sunshine.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/sunshine.nix b/nixos/modules/services/networking/sunshine.nix
index 61c6bdf387b7..7299ac8a1461 100644
--- a/nixos/modules/services/networking/sunshine.nix
+++ b/nixos/modules/services/networking/sunshine.nix
@@ -147,7 +147,7 @@ in
       ];
     };
 
-    boot.kernelModules = [ "uinput" ];
+    hardware.uinput.enable = true;
 
     services.udev.packages = [ cfg.package ];
 
