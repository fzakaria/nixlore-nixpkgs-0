From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-solaredge-exporter: 0.1.10 -> 0.1.11
Date: Tue, 24 Nov 2026 23:45:57 +0000
Message-ID: <592742.patch.5a3b6d9e4783@nixpkgs.nixlore.dev>
In-Reply-To: <592742@nixpkgs.nixlore.dev>
References: <592742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592742/commits/5a3b6d9e47834cea9433e5aebf1a7fb0daf1fa51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-solaredge-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-solaredge-exporter/package.nix b/pkgs/by-name/pr/prometheus-solaredge-exporter/package.nix
index e475e8510323..98f59337ed86 100644
--- a/pkgs/by-name/pr/prometheus-solaredge-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-solaredge-exporter/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "prometheus-solaredge-exporter";
-  version = "0.1.10";
+  version = "0.1.11";
 
   src = fetchFromGitHub {
     owner = "paepckehh";
     repo = "solaredge_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YAgy+brXKu82SaFrzenu89R+1cMBboBsvTA8ziSQnKI=";
+    hash = "sha256-HyKTIKELya+ENOoqyvtq1Ul/Dfs3jT2SZvyjzuhkHWo=";
   };
 
   ldflags = [
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     "-X github.com/prometheus/common/version.Version=${finalAttrs.version}"
   ];
 
-  vendorHash = "sha256-M+fJQgOQ6ClQSGKRiWUcEvkEuHVi17G8GiCxsoBzXiE=";
+  vendorHash = "sha256-ZTTVzkD+c1SXkKzPHQRq7ZYsJL2k7+K0hAb4kBp6eb8=";
 
   passthru.updateScript = nix-update-script { };
 
