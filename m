From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] grafana: Add changelog
Date: Fri, 28 Nov 2025 15:48:09 +0000
Message-ID: <465967.patch.ddc1dbb01d75@nixpkgs.nixlore.dev>
In-Reply-To: <465967@nixpkgs.nixlore.dev>
References: <465967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465967/commits/ddc1dbb01d7599e1e9216a7dbbf260571aaf6b02
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/grafana/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index ae21474d2074..389a4c4d9461 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -154,6 +154,7 @@ buildGoModule (finalAttrs: {
     description = "Gorgeous metric viz, dashboards & editors for Graphite, InfluxDB & OpenTSDB";
     license = licenses.agpl3Only;
     homepage = "https://grafana.com";
+    changelog = "https://github.com/grafana/grafana/releases/tag/v${finalAttrs.version}";
     maintainers = with maintainers; [
       offline
       fpletz
