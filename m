From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-image-renderer: 5.7.3 -> 5.8.11
Date: Sat, 20 Jun 2026 09:17:03 +0000
Message-ID: <533552.patch.e48f3bbabfdf@nixpkgs.nixlore.dev>
In-Reply-To: <533552@nixpkgs.nixlore.dev>
References: <533552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533552/commits/e48f3bbabfdf759fa6daaff032b6ed11b9b93b53
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLogs:
* https://github.com/grafana/grafana-image-renderer/releases/tag/v5.8.0
* https://github.com/grafana/grafana-image-renderer/releases/tag/v5.8.1
* https://github.com/grafana/grafana-image-renderer/releases/tag/v5.8.2
* https://github.com/grafana/grafana-image-renderer/releases/tag/v5.8.3
* https://github.com/grafana/grafana-image-renderer/releases/tag/v5.8.4
* https://github.com/grafana/grafana-image-renderer/releases/tag/v5.8.5
* https://github.com/grafana/grafana-image-renderer/releases/tag/v5.8.6
* https://github.com/grafana/grafana-image-renderer/releases/tag/v5.8.7
* https://github.com/grafana/grafana-image-renderer/releases/tag/v5.8.8
* https://github.com/grafana/grafana-image-renderer/releases/tag/v5.8.9
* https://github.com/grafana/grafana-image-renderer/releases/tag/v5.8.10
* https://github.com/grafana/grafana-image-renderer/releases/tag/v5.8.11

(cherry picked from commit b86f3df2ddd6a886f53fb6989159e88deda99905)
---
 pkgs/by-name/gr/grafana-image-renderer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-image-renderer/package.nix b/pkgs/by-name/gr/grafana-image-renderer/package.nix
index c48f30f86fa1..151889764c33 100644
--- a/pkgs/by-name/gr/grafana-image-renderer/package.nix
+++ b/pkgs/by-name/gr/grafana-image-renderer/package.nix
@@ -6,19 +6,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "grafana-image-renderer";
-  version = "5.7.3";
+  version = "5.8.11";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "grafana-image-renderer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CrJkBx2BMGlFtqXR174A5CVTH2GIZHTVxxwJjCi68pg=";
+    hash = "sha256-qNi268XHyKQ2kvT24ovhzUEREaYMXWlGHfcuyRHjRYQ=";
   };
 
-  vendorHash = "sha256-3nd0m0PltTiJX5e1tbQ7LSgUmDRXC8nRktOVAIgHOCU=";
+  vendorHash = "sha256-QiseTdsFOBg3aDYpdmLHfXL9eFll6iJo4wSKwXvdGnM=";
 
   postPatch = ''
-    substituteInPlace go.mod --replace-fail 'go 1.26.1' 'go 1.25.7'
+    substituteInPlace go.mod --replace-fail 'go 1.26.4' 'go 1.26.3'
   '';
 
   subPackages = [ "." ];
