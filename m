From: "bstanderline" <153822813+bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] zabbix72: Mark as EOL
Date: Thu, 07 May 2026 13:00:30 +0000
Message-ID: <517677.patch.4238c8ce3ad3@nixpkgs.nixlore.dev>
In-Reply-To: <517677@nixpkgs.nixlore.dev>
References: <517677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517677/commits/4238c8ce3ad344990db3ffe0ea2ef6393e6b45c3
X-GitHub-Login: bstanderline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Removed from unstable
---
 pkgs/servers/monitoring/zabbix/agent.nix  | 5 +++++
 pkgs/servers/monitoring/zabbix/agent2.nix | 5 +++++
 pkgs/servers/monitoring/zabbix/proxy.nix  | 5 +++++
 pkgs/servers/monitoring/zabbix/server.nix | 5 +++++
 pkgs/servers/monitoring/zabbix/web.nix    | 5 +++++
 5 files changed, 25 insertions(+)

diff --git a/pkgs/servers/monitoring/zabbix/agent.nix b/pkgs/servers/monitoring/zabbix/agent.nix
index 8266301b77c3..52801e783316 100644
--- a/pkgs/servers/monitoring/zabbix/agent.nix
+++ b/pkgs/servers/monitoring/zabbix/agent.nix
@@ -48,6 +48,11 @@ import ./versions.nix (
     meta = {
       description = "Enterprise-class open source distributed monitoring solution (client-side agent)";
       homepage = "https://www.zabbix.com/";
+      knownVulnerabilities =
+        if (lib.versions.majorMinor version == "7.2") then
+          [ "Zabbix 7.2 has reached end-of-life on 2025-12-31" ]
+        else
+          [ ];
       license =
         if (lib.versions.major version >= "7") then lib.licenses.agpl3Only else lib.licenses.gpl2Plus;
       maintainers = with lib.maintainers; [
diff --git a/pkgs/servers/monitoring/zabbix/agent2.nix b/pkgs/servers/monitoring/zabbix/agent2.nix
index 1bd5bae89d3a..d6493aa280cb 100644
--- a/pkgs/servers/monitoring/zabbix/agent2.nix
+++ b/pkgs/servers/monitoring/zabbix/agent2.nix
@@ -81,6 +81,11 @@ import ./versions.nix (
     meta = {
       description = "Enterprise-class open source distributed monitoring solution (client-side agent)";
       homepage = "https://www.zabbix.com/";
+      knownVulnerabilities =
+        if (lib.versions.majorMinor version == "7.2") then
+          [ "Zabbix 7.2 has reached end-of-life on 2025-12-31" ]
+        else
+          [ ];
       license =
         if (lib.versions.major version >= "7") then lib.licenses.agpl3Only else lib.licenses.gpl2Plus;
       maintainers = with lib.maintainers; [
diff --git a/pkgs/servers/monitoring/zabbix/proxy.nix b/pkgs/servers/monitoring/zabbix/proxy.nix
index 0abcc99803e7..9f7f31bc2800 100644
--- a/pkgs/servers/monitoring/zabbix/proxy.nix
+++ b/pkgs/servers/monitoring/zabbix/proxy.nix
@@ -119,6 +119,11 @@ import ./versions.nix (
     meta = {
       description = "Enterprise-class open source distributed monitoring solution (client-server proxy)";
       homepage = "https://www.zabbix.com/";
+      knownVulnerabilities =
+        if (lib.versions.majorMinor version == "7.2") then
+          [ "Zabbix 7.2 has reached end-of-life on 2025-12-31" ]
+        else
+          [ ];
       license =
         if (lib.versions.major version >= "7") then lib.licenses.agpl3Only else lib.licenses.gpl2Plus;
       maintainers = with lib.maintainers; [
diff --git a/pkgs/servers/monitoring/zabbix/server.nix b/pkgs/servers/monitoring/zabbix/server.nix
index 369d34a5de9f..aa9477730e2b 100644
--- a/pkgs/servers/monitoring/zabbix/server.nix
+++ b/pkgs/servers/monitoring/zabbix/server.nix
@@ -120,6 +120,11 @@ import ./versions.nix (
     meta = {
       description = "Enterprise-class open source distributed monitoring solution";
       homepage = "https://www.zabbix.com/";
+      knownVulnerabilities =
+        if (lib.versions.majorMinor version == "7.2") then
+          [ "Zabbix 7.2 has reached end-of-life on 2025-12-31" ]
+        else
+          [ ];
       license =
         if (lib.versions.major version >= "7") then lib.licenses.agpl3Only else lib.licenses.gpl2Plus;
       maintainers = with lib.maintainers; [
diff --git a/pkgs/servers/monitoring/zabbix/web.nix b/pkgs/servers/monitoring/zabbix/web.nix
index a447c6e6b74f..de539b10a17e 100644
--- a/pkgs/servers/monitoring/zabbix/web.nix
+++ b/pkgs/servers/monitoring/zabbix/web.nix
@@ -31,6 +31,11 @@ import ./versions.nix (
     meta = {
       description = "Enterprise-class open source distributed monitoring solution (web frontend)";
       homepage = "https://www.zabbix.com/";
+      knownVulnerabilities =
+        if (lib.versions.majorMinor version == "7.2") then
+          [ "Zabbix 7.2 has reached end-of-life on 2025-12-31" ]
+        else
+          [ ];
       license =
         if (lib.versions.major version >= "7") then lib.licenses.agpl3Only else lib.licenses.gpl2Plus;
       maintainers = with lib.maintainers; [
