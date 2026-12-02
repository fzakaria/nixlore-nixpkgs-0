From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-opnsense-exporter: 0.0.19 -> 0.0.20
Date: Wed, 02 Dec 2026 11:18:18 +0000
Message-ID: <596559.patch.5f83a2cfa402@nixpkgs.nixlore.dev>
In-Reply-To: <596559@nixpkgs.nixlore.dev>
References: <596559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596559/commits/5f83a2cfa402d769c096ab7a4d51f7ccbd2aacd2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-opnsense-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-opnsense-exporter/package.nix b/pkgs/by-name/pr/prometheus-opnsense-exporter/package.nix
index aef70d711dae..4bc9e9139554 100644
--- a/pkgs/by-name/pr/prometheus-opnsense-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-opnsense-exporter/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "prometheus-opnsense-exporter";
-  version = "0.0.19";
+  version = "0.0.20";
 
   src = fetchFromGitHub {
     owner = "AthennaMind";
     repo = "opnsense-exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5N8C3ji2V9WRnC6y22kaNtwLlol8BBJXAIiEX/xkEcQ=";
+    hash = "sha256-3gvczi8hqXqFtWFuyOqzqeDE+U+3vT0E52d1oGrLDM8=";
   };
 
   ldflags = [
