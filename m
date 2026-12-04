From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-nginx-exporter: 1.5.3 -> 1.5.4
Date: Fri, 04 Dec 2026 19:29:08 +0000
Message-ID: <597619.patch.478cf9f9d70d@nixpkgs.nixlore.dev>
In-Reply-To: <597619@nixpkgs.nixlore.dev>
References: <597619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597619/commits/478cf9f9d70da6914e63a1970f897728b94c7519
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-nginx-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-nginx-exporter/package.nix b/pkgs/by-name/pr/prometheus-nginx-exporter/package.nix
index 1b6d09f3cabd..509614daea98 100644
--- a/pkgs/by-name/pr/prometheus-nginx-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-nginx-exporter/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "nginx_exporter";
-  version = "1.5.3";
+  version = "1.5.4";
 
   src = fetchFromGitHub {
     owner = "nginx";
     repo = "nginx-prometheus-exporter";
     rev = "v${version}";
-    sha256 = "sha256-TrLgMYzlvTWgGfFkpGziflx6t7k0zee7IlpTraBEinw=";
+    sha256 = "sha256-ahrBd1JaGhSoG9UVXKKd0XRqSaHHFO7C4qVHTo1Yoc4=";
   };
 
-  vendorHash = "sha256-56jLUx/0kJIa+rk0k/ZBuV18Egy00AmzHZnvKXWHjf0=";
+  vendorHash = "sha256-lyjttPfNIGTNW0iLxjP2/J09WmPDhD3jjvzfFi5twLo=";
 
   ldflags =
     let
