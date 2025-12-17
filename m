From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-cloudflare-exporter: 0.3.0 -> 0.2.3
Date: Wed, 17 Dec 2025 18:06:51 +0000
Message-ID: <471735.patch.39a4d61babd0@nixpkgs.nixlore.dev>
In-Reply-To: <471735@nixpkgs.nixlore.dev>
References: <471735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471735/commits/39a4d61babd0ff5221a7cb4cd4613d5dae00d8b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/cloudflare-exporter.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/cloudflare-exporter.nix b/pkgs/servers/monitoring/prometheus/cloudflare-exporter.nix
index bc2ff882794b..23006aa80ac1 100644
--- a/pkgs/servers/monitoring/prometheus/cloudflare-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/cloudflare-exporter.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "cloudflare-exporter";
-  version = "0.3.0";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "lablabs";
     repo = pname;
     tag = "cloudflare-exporter-${version}";
-    sha256 = "sha256-rfnAGBuY6HoWzZkYp9u+Ee3xhWb6Se2RkkSIWBvjUYY=";
+    sha256 = "sha256-lQltG8T3V7L81bKj4yoP0rHEeBRQWFAZ1e7y/1+UbIM=";
   };
 
   vendorHash = "sha256-v8qw4Cofw0vOrEg5oo9YtRabXMrjpQ+tI4l+A43JllA=";
