From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-nginx-exporter: 1.5.1 -> 1.5.3
Date: Sun, 23 Aug 2026 05:00:19 +0000
Message-ID: <555618.patch.03d05124b6ee@nixpkgs.nixlore.dev>
In-Reply-To: <555618@nixpkgs.nixlore.dev>
References: <555618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555618/commits/03d05124b6eececf7238dc0a467cbb8da66c7fa4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-nginx-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-nginx-exporter/package.nix b/pkgs/by-name/pr/prometheus-nginx-exporter/package.nix
index db4fdd33c93b..1b6d09f3cabd 100644
--- a/pkgs/by-name/pr/prometheus-nginx-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-nginx-exporter/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "nginx_exporter";
-  version = "1.5.1";
+  version = "1.5.3";
 
   src = fetchFromGitHub {
     owner = "nginx";
     repo = "nginx-prometheus-exporter";
     rev = "v${version}";
-    sha256 = "sha256-BJf5gL+bkT6g28OVhGM29IwuLfFz3HPAo/DZzg5Eoqk=";
+    sha256 = "sha256-TrLgMYzlvTWgGfFkpGziflx6t7k0zee7IlpTraBEinw=";
   };
 
-  vendorHash = "sha256-lMLJvfB85kGAaPffRd7fz+PAFddSnVS2kzJHRKdnGH4=";
+  vendorHash = "sha256-56jLUx/0kJIa+rk0k/ZBuV18Egy00AmzHZnvKXWHjf0=";
 
   ldflags =
     let
