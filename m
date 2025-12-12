From: "Alex Pearwin" <alex@pearwin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus/mqtt-exporter: correct MQTT_IGNORED_TOPICS variable name
Date: Fri, 12 Dec 2025 23:51:47 +0000
Message-ID: <470291.patch.66c85a2ce366@nixpkgs.nixlore.dev>
In-Reply-To: <470291@nixpkgs.nixlore.dev>
References: <470291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470291/commits/66c85a2ce366919dc70099abb6a2a20be5cd84af
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 40fc0e0cdaadce8c22c3e8775b8c24ec48620450)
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
