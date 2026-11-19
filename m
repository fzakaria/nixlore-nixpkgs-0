From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nagiosPlugins.check_systemd: fix license
Date: Thu, 19 Nov 2026 05:13:05 +0000
Message-ID: <590226.patch.84843cd5d38a@nixpkgs.nixlore.dev>
In-Reply-To: <590226@nixpkgs.nixlore.dev>
References: <590226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590226/commits/84843cd5d38a1a037a834d8e7727996c4ea6c4be
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 .../servers/monitoring/nagios-plugins/check_systemd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/nagios-plugins/check_systemd/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_systemd/default.nix
index 2c8c33e0498b..26bed21161ed 100644
--- a/pkgs/servers/monitoring/nagios-plugins/check_systemd/default.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/check_systemd/default.nix
@@ -42,7 +42,7 @@ python3Packages.buildPythonApplication rec {
     changelog = "https://github.com/Josef-Friedrich/check_systemd/releases";
     description = "Nagios / Icinga monitoring plugin to check systemd for failed units";
     homepage = "https://github.com/Josef-Friedrich/check_systemd";
-    license = lib.licenses.lgpl2Only;
+    license = lib.licenses.lgpl21Only;
     mainProgram = "check_systemd";
     maintainers = with lib.maintainers; [ symphorien ];
     platforms = lib.platforms.linux;
