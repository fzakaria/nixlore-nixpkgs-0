From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] influxdb2-cli: add kamadorueda to maintainers
Date: Sun, 08 Nov 2026 08:48:59 +0000
Message-ID: <584864.patch.78713381e2c8@nixpkgs.nixlore.dev>
In-Reply-To: <584864@nixpkgs.nixlore.dev>
References: <584864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584864/commits/78713381e2c88499a4fb8f372dd359813f3e9887
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/in/influxdb2-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/influxdb2-cli/package.nix b/pkgs/by-name/in/influxdb2-cli/package.nix
index 41c747f4bbd4..5e7ee8a93e1a 100644
--- a/pkgs/by-name/in/influxdb2-cli/package.nix
+++ b/pkgs/by-name/in/influxdb2-cli/package.nix
@@ -47,7 +47,7 @@ buildGoModule {
     description = "CLI for managing resources in InfluxDB v2";
     license = lib.licenses.mit;
     homepage = "https://influxdata.com/";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "influx";
   };
 }
