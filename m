From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] promtail: 3.5.8 -> 3.6.0
Date: Tue, 18 Nov 2025 03:13:20 +0000
Message-ID: <462767.patch.5633927f8bd7@nixpkgs.nixlore.dev>
In-Reply-To: <462767@nixpkgs.nixlore.dev>
References: <462767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462767/commits/5633927f8bd735b18b960dc23e026b0f9b79e158
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-loki/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-loki/package.nix b/pkgs/by-name/gr/grafana-loki/package.nix
index c7bfe7fbae66..bf0c576e0d7e 100644
--- a/pkgs/by-name/gr/grafana-loki/package.nix
+++ b/pkgs/by-name/gr/grafana-loki/package.nix
@@ -12,14 +12,14 @@
 }:
 
 buildGoModule rec {
-  version = "3.5.8";
+  version = "3.6.0";
   pname = "grafana-loki";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "loki";
     rev = "v${version}";
-    hash = "sha256-BTAjlA8jk75tkgUpSJrEe4m9aVUav3eeTk7IjT2AYlY=";
+    hash = "sha256-ENeu7WtqcyHc15fy1NhMj7hfeUbhap/GmwI8A+T1X9A=";
   };
 
   vendorHash = null;
