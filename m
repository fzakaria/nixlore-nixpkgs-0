From: "yunfachi" <git@ynf.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/profiles/minimal: disable xdg desktop menu specification
Date: Mon, 01 Jun 2026 10:56:50 +0000
Message-ID: <526700.patch.ae0cb687d671@nixpkgs.nixlore.dev>
In-Reply-To: <526700@nixpkgs.nixlore.dev>
References: <526700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526700/commits/ae0cb687d671df4292eda0f88fd82bc51f66ead7
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/minimal.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
index cdae31709812..07dc40516636 100644
--- a/nixos/modules/profiles/minimal.nix
+++ b/nixos/modules/profiles/minimal.nix
@@ -36,6 +36,7 @@ in
   xdg = {
     autostart.enable = mkDefault false;
     icons.enable = mkDefault false;
+    menus.enable = mkDefault false;
     mime.enable = mkDefault false;
     sounds.enable = mkDefault false;
   };
