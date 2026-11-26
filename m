From: "Uriel" <imurx@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-exporters/exportarr: add sabnzbd
Date: Thu, 26 Nov 2026 02:57:41 +0000
Message-ID: <593407.patch.3be7dabfb15e@nixpkgs.nixlore.dev>
In-Reply-To: <593407@nixpkgs.nixlore.dev>
References: <593407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593407/commits/3be7dabfb15e60ffb0bcdf5eb9cfe9adb0dbdbf2
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/prometheus/exporters.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index b52686d0916d..b489871aedc8 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -193,6 +193,10 @@ let
           name = "exportarr";
           type = "sonarr";
         };
+        exportarr-sabnzbd = {
+          name = "exportarr";
+          type = "sabnzbd";
+        };
       }
     );
 
