From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-elasticsearch-exporter: 1.10.0 -> 1.11.0
Date: Mon, 13 Jul 2026 03:00:29 +0000
Message-ID: <541296.patch.5fbe7f993fb6@nixpkgs.nixlore.dev>
In-Reply-To: <541296@nixpkgs.nixlore.dev>
References: <541296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541296/commits/5fbe7f993fb62ff8cf170659efb60da033481c8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-elasticsearch-exporter/package.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-elasticsearch-exporter/package.nix b/pkgs/by-name/pr/prometheus-elasticsearch-exporter/package.nix
index 17d5856e6906..6fbb6165e04d 100644
--- a/pkgs/by-name/pr/prometheus-elasticsearch-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-elasticsearch-exporter/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "elasticsearch_exporter";
-  version = "1.10.0";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "prometheus-community";
     repo = "elasticsearch_exporter";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-xVDqyYYwzxfFxZ3K2SMFfPoJw47SXS6czsWLC++LOOk=";
+    hash = "sha256-RZ/GyBVZjP7Co6/QORhhllC62x1V7Cfujg821g7Kyf0=";
   };
 
-  vendorHash = "sha256-8y0M1b34eJpuHOuXPemhB5kKwBSgU7cMFxOaIZFS/bo=";
+  vendorHash = "sha256-+Xmj+oNv9ODlKOpnwpGyjz0cZT4F4txJr0KcCMtUwQc=";
 
   passthru.tests = { inherit (nixosTests.prometheus-exporters) elasticsearch; };
 
