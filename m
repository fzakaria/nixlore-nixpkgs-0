From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/opentelemetry-collector: use path type for generated config
Date: Wed, 02 Sep 2026 09:06:42 +0000
Message-ID: <559055.patch.5024509228f6@nixpkgs.nixlore.dev>
In-Reply-To: <559055@nixpkgs.nixlore.dev>
References: <559055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559055/commits/5024509228f6aabdf5c36c6988aa2b35bde0fb84
X-GitHub-Login: mmanciop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/opentelemetry-collector.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/opentelemetry-collector.nix b/nixos/modules/services/monitoring/opentelemetry-collector.nix
index 5adb16314923..b5449c34008e 100644
--- a/nixos/modules/services/monitoring/opentelemetry-collector.nix
+++ b/nixos/modules/services/monitoring/opentelemetry-collector.nix
@@ -83,7 +83,7 @@ in
   };
 
   options.system.build.opentelemetryCollectorConfig = mkOption {
-    type = types.package;
+    type = types.path;
     readOnly = true;
     internal = true;
     description = ''
