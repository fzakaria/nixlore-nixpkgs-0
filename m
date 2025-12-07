From: "Alex Pearwin" <alex@pearwin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus/mqtt-exporter: correct MQTT_IGNORED_TOPICS variable name
Date: Sun, 07 Dec 2025 23:01:42 +0000
Message-ID: <468817.patch.40fc0e0cdaad@nixpkgs.nixlore.dev>
In-Reply-To: <468817@nixpkgs.nixlore.dev>
References: <468817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468817/commits/40fc0e0cdaadce8c22c3e8775b8c24ec48620450
X-GitHub-Login: alexpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/prometheus/exporters/mqtt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mqtt.nix b/nixos/modules/services/monitoring/prometheus/exporters/mqtt.nix
index d1d6fcf6e2de..f9fbb3d323da 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/mqtt.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/mqtt.nix
@@ -115,7 +115,7 @@ in
       KEEP_FULL_TOPIC = toConfigBoolean cfg.keepFullTopic;
       LOG_LEVEL = cfg.logLevel;
       LOG_MQTT_MESSAGE = toConfigBoolean cfg.logMqttMessage;
-      MQTT_IGNORED_TOPIC = toConfigList cfg.mqttIgnoredTopics;
+      MQTT_IGNORED_TOPICS = toConfigList cfg.mqttIgnoredTopics;
       MQTT_ADDRESS = cfg.mqttAddress;
       MQTT_PORT = toString cfg.mqttPort;
       MQTT_TOPIC = cfg.mqttTopic;
