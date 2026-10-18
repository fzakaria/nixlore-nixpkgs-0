From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-zfs-exporter: 2.4.2 -> 2.5.2
Date: Sun, 18 Oct 2026 06:06:29 +0000
Message-ID: <575499.patch.5ae3a08d5636@nixpkgs.nixlore.dev>
In-Reply-To: <575499@nixpkgs.nixlore.dev>
References: <575499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575499/commits/5ae3a08d5636cf784f78352d9b438d452e0e90cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-zfs-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-zfs-exporter/package.nix b/pkgs/by-name/pr/prometheus-zfs-exporter/package.nix
index 82d8de94f02c..11fd6bd7c81e 100644
--- a/pkgs/by-name/pr/prometheus-zfs-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-zfs-exporter/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "zfs_exporter";
-  version = "2.4.2";
+  version = "2.5.2";
 
   src = fetchFromGitHub {
     owner = "pdf";
     repo = "zfs_exporter";
     rev = "v" + version;
-    hash = "sha256-KG812Ta5FOsroMM4jHAnttHFY+7ifYCyTUWXKsaoMhY=";
+    hash = "sha256-cI7ODYGGDKt7JJ7/80i/Z9vkZ32wc6AnJimd9P8b98A=";
   };
 
   vendorHash = "sha256-yt1JdxycBuKU0JBpKW3lzjnkfXmEguunIZx+LjwBX58=";
