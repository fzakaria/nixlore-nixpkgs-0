From: "Karl Beecken" <karl@beecken.berlin>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/esphome: add karlbeecken as maintainer
Date: Mon, 23 Nov 2026 12:18:33 +0000
Message-ID: <592099.patch.ea26a4bc8dc8@nixpkgs.nixlore.dev>
In-Reply-To: <592099@nixpkgs.nixlore.dev>
References: <592099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592099/commits/ea26a4bc8dc88b2d454bb07acbdbc5f736f82b2c
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/home-automation/esphome.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
index e16281cb8626..954c404d80d2 100644
--- a/nixos/modules/services/home-automation/esphome.nix
+++ b/nixos/modules/services/home-automation/esphome.nix
@@ -46,6 +46,7 @@ in
   meta.maintainers = with maintainers; [
     oddlama
     AAAAAASomeThingsFailToEvaluate
+    karlbeecken
   ];
 
   options.services.esphome = {
