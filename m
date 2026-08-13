From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-json-exporter: 0.7.0 -> 0.8.0
Date: Thu, 13 Aug 2026 14:33:51 +0000
Message-ID: <552317.patch.cefe20655faf@nixpkgs.nixlore.dev>
In-Reply-To: <552317@nixpkgs.nixlore.dev>
References: <552317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552317/commits/cefe20655faf2b50f6f04ccc4fa435578f6f5038
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-json-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-json-exporter/package.nix b/pkgs/by-name/pr/prometheus-json-exporter/package.nix
index 49fe34d98622..ea64ca3f20cc 100644
--- a/pkgs/by-name/pr/prometheus-json-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-json-exporter/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "prometheus-json-exporter";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "prometheus-community";
     repo = "json_exporter";
     rev = "v${version}";
-    sha256 = "sha256-Zeq4gbwGd16MkGQRL8+bq0Ns06Yg+H9GAEo3qaMGDbc=";
+    sha256 = "sha256-nmpErJCp31hxjVmVGaUiuKF/ya92vs+Cqw95EOFJ0BQ=";
   };
 
-  vendorHash = "sha256-41JsxA3CfQjiwZw/2KP4Re4g3gmexadHuN0lUP5rjdo=";
+  vendorHash = "sha256-xyRr78fkiKI9udQHqr/CBwhBts9zNTA3mhRDjGVsyZA=";
 
   passthru.tests = { inherit (nixosTests.prometheus-exporters) json; };
 
