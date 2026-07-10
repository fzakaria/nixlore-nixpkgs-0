From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-graphite-exporter: 0.16.0 -> 0.17.0
Date: Fri, 10 Jul 2026 19:33:57 +0000
Message-ID: <540480.patch.e119771b974d@nixpkgs.nixlore.dev>
In-Reply-To: <540480@nixpkgs.nixlore.dev>
References: <540480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540480/commits/e119771b974d6013999f823febf336fa09872c26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-graphite-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-graphite-exporter/package.nix b/pkgs/by-name/pr/prometheus-graphite-exporter/package.nix
index 4837b6d6190a..b5682d0e463a 100644
--- a/pkgs/by-name/pr/prometheus-graphite-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-graphite-exporter/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "graphite-exporter";
-  version = "0.16.0";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "prometheus";
     repo = "graphite_exporter";
     rev = "v${version}";
-    hash = "sha256-Dr7I4+gQXZYKUMnf/P9DgLYRb4SRaDnvqvDwHfMpAn0=";
+    hash = "sha256-JpehjKj2M+BShrd3OUWuxaznmyVTjvOp1oYt/kHCcaw=";
   };
 
-  vendorHash = "sha256-f/ZJi3C11O+xAfXo544tlJcAt0MnTknuRmw01JXj82k=";
+  vendorHash = "sha256-Z5RrHSTJ4oy+Sa3pu0ADFnSWZSk6/OH3nDzmIU1p5/U=";
 
   checkFlags =
     let
