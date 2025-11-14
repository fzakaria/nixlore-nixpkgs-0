From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-sabnzbd-exporter: 0.1.78 -> 0.1.80
Date: Fri, 14 Nov 2025 11:13:48 +0000
Message-ID: <461542.patch.41a86d63a956@nixpkgs.nixlore.dev>
In-Reply-To: <461542@nixpkgs.nixlore.dev>
References: <461542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461542/commits/41a86d63a956051fb74d471b5c549c95f1d9ac68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/sabnzbd-exporter.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/sabnzbd-exporter.nix b/pkgs/servers/monitoring/prometheus/sabnzbd-exporter.nix
index 05034b4b3327..1185891b60e6 100644
--- a/pkgs/servers/monitoring/prometheus/sabnzbd-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/sabnzbd-exporter.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "sabnzbd_exporter";
-  version = "0.1.78";
+  version = "0.1.80";
 
   format = "other";
 
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication rec {
     owner = "msroest";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-BLqG2I7D/bqRj6+/LUKOimmTRTH/kRdukkGdOJT3+PA=";
+    hash = "sha256-9oL9Zbzzbr0hZjOdkaH86Tho6gaR+/6uAMreLwYzB8o=";
   };
 
   propagatedBuildInputs = with python3Packages; [
