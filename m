From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/alertmanager-gotify-bridge: ProtectProc = true -> "invisible"
Date: Sun, 06 Sep 2026 06:48:28 +0000
Message-ID: <560443.patch.71cf81d41cc2@nixpkgs.nixlore.dev>
In-Reply-To: <560443@nixpkgs.nixlore.dev>
References: <560443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560443/commits/71cf81d41cc2083121f9bfdb2383c723aec404c9
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/alertmanager-gotify-bridge.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager-gotify-bridge.nix b/nixos/modules/services/monitoring/prometheus/alertmanager-gotify-bridge.nix
index 21325a7da756..ecbd58134e28 100644
--- a/nixos/modules/services/monitoring/prometheus/alertmanager-gotify-bridge.nix
+++ b/nixos/modules/services/monitoring/prometheus/alertmanager-gotify-bridge.nix
@@ -158,7 +158,7 @@ in
         ProtectKernelLogs = true;
         ProtectKernelTunables = true;
         ProtectHostname = true;
-        ProtectProc = true;
+        ProtectProc = "invisible";
         RestrictAddressFamilies = [
           "AF_INET"
           "AF_INET6"
