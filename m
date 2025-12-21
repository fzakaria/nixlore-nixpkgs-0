From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-shelly-exporter: 1.0.0 -> 0-unstable-2025-03-19
Date: Sun, 21 Dec 2025 21:14:59 +0000
Message-ID: <473086.patch.5c42bb011177@nixpkgs.nixlore.dev>
In-Reply-To: <473086@nixpkgs.nixlore.dev>
References: <473086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473086/commits/5c42bb011177e9e894ef9ab8dea8e4600f7ac9aa
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/shelly-exporter.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/shelly-exporter.nix b/pkgs/servers/monitoring/prometheus/shelly-exporter.nix
index 955999592903..566d8c338077 100644
--- a/pkgs/servers/monitoring/prometheus/shelly-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/shelly-exporter.nix
@@ -5,15 +5,15 @@
   nixosTests,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "shelly_exporter";
-  version = "1.0.0";
+  version = "0-unstable-2025-03-19";
 
   src = fetchFromGitHub {
     owner = "aexel90";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-L0TuBDq5eEahQvzqd1WuvmXuQbbblCM+Nvj15IybnVo=";
+    repo = "shelly_exporter";
+    rev = "2e82fb01ec9337f6e2c68267e6d43c0f1677c481";
+    hash = "sha256-FYz0hmZiVWL6/bBccOBzFVpjN8HqbG+7+uODC2LwxZk=";
   };
 
   vendorHash = "sha256-BCrge2xLT4b4wpYA+zcsH64a/nfV8+HeZF7L49p2gEw=";
