From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-domain-exporter: 1.24.1 -> 1.25.0
Date: Mon, 23 Mar 2026 06:57:33 +0000
Message-ID: <502441.patch.fa7323d91daa@nixpkgs.nixlore.dev>
In-Reply-To: <502441@nixpkgs.nixlore.dev>
References: <502441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502441/commits/fa7323d91daac43e5a473b03fa5d766b3e210b96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-domain-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-domain-exporter/package.nix b/pkgs/by-name/pr/prometheus-domain-exporter/package.nix
index eca8d1096e43..34727bc58a8c 100644
--- a/pkgs/by-name/pr/prometheus-domain-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-domain-exporter/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "domain-exporter";
-  version = "1.24.1";
+  version = "1.25.0";
 
   src = fetchFromGitHub {
     owner = "caarlos0";
     repo = "domain_exporter";
     rev = "v${version}";
-    hash = "sha256-qk/shaWY7M2JDx6W4e7z8Nv7yWUZKZNGZE/mj4zCZHw=";
+    hash = "sha256-LZsw3k/4h6nOVoaGiOASWrvIQf4wI6nSNuAjXsWcnd8=";
   };
 
-  vendorHash = "sha256-1j5alRdCbO/ZJhuvVuiSsNBMRm7RqMOY/ex6US7qaxU=";
+  vendorHash = "sha256-gBcog+hw8yKYEBH6iokO7vnfDZn7zS0N/MWOGomxJGw=";
 
   doCheck = false; # needs internet connection
 
