From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mediamtx: use correct yaml version
Date: Fri, 28 Aug 2026 23:20:17 +0000
Message-ID: <557545.patch.7d47ca996339@nixpkgs.nixlore.dev>
In-Reply-To: <557545@nixpkgs.nixlore.dev>
References: <557545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557545/commits/7d47ca99633919c804e72ab47c5d886c829c7a2c
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/mediamtx.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/video/mediamtx.nix b/nixos/modules/services/video/mediamtx.nix
index bb5ba895e01e..173b1ffed4f9 100644
--- a/nixos/modules/services/video/mediamtx.nix
+++ b/nixos/modules/services/video/mediamtx.nix
@@ -7,7 +7,7 @@
 
 let
   cfg = config.services.mediamtx;
-  format = pkgs.formats.yaml { };
+  format = pkgs.formats.yaml_1_2 { };
 in
 {
   meta.maintainers = with lib.maintainers; [ fpletz ];
