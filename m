From: "tea" <tea@teatwig.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mosquitto: add `retain_expiry_interval` freeform key
Date: Mon, 22 Sep 2025 19:39:39 +0000
Message-ID: <445313.patch.6adbfa11c581@nixpkgs.nixlore.dev>
In-Reply-To: <445313@nixpkgs.nixlore.dev>
References: <445313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445313/commits/6adbfa11c581e0da909e70ab96bd10e824f28694
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/mosquitto.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
index c9e0a2738fa5..9ac643706d40 100644
--- a/nixos/modules/services/networking/mosquitto.nix
+++ b/nixos/modules/services/networking/mosquitto.nix
@@ -518,6 +518,7 @@ let
     pid_file = 1;
     queue_qos0_messages = 1;
     retain_available = 1;
+    retain_expiry_interval = 1;
     set_tcp_nodelay = 1;
     sys_interval = 1;
     upgrade_outgoing_qos = 1;
