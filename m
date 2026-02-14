From: "Uzlkav" <177883133+Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/auto-cpufreq: Add example
Date: Sat, 14 Feb 2026 06:33:12 +0000
Message-ID: <490311.patch.48db711d0967@nixpkgs.nixlore.dev>
In-Reply-To: <490311@nixpkgs.nixlore.dev>
References: <490311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490311/commits/48db711d09672c37b4f89dfae4d60f03daa9d845
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an example for services.auto-cpufreq.settings, to make it easier to
understand how its used.
---
 nixos/modules/services/hardware/auto-cpufreq.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/hardware/auto-cpufreq.nix b/nixos/modules/services/hardware/auto-cpufreq.nix
index 7c88b63f604e..71461fc8ff95 100644
--- a/nixos/modules/services/hardware/auto-cpufreq.nix
+++ b/nixos/modules/services/hardware/auto-cpufreq.nix
@@ -24,6 +24,16 @@ in
         '';
 
         default = { };
+        example = {
+          charger = {
+            governor = "performance";
+            turbo = "auto";
+          };
+          battery = {
+            governor = "powersave";
+            turbo = "never";
+          };
+        };
         type = lib.types.submodule { freeformType = format.type; };
       };
     };
