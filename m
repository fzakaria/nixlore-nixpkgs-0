From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-qbittorrent-exporter: 2.0.2 -> 2.0.4
Date: Sat, 07 Nov 2026 14:46:27 +0000
Message-ID: <584521.patch.7adafddb5aad@nixpkgs.nixlore.dev>
In-Reply-To: <584521@nixpkgs.nixlore.dev>
References: <584521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584521/commits/7adafddb5aad38c3c83bd59ba615c6dc61c91c99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix b/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix
index f215b80bac5c..73248866854d 100644
--- a/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "prometheus-qbittorrent-exporter";
-  version = "2.0.2";
+  version = "2.0.4";
 
   src = fetchFromGitHub {
     owner = "martabal";
     repo = "qbittorrent-exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mPmoaqQp/TOryJxDm5/7hybBxEIn8TaSf/+KTNYmZOE=";
+    hash = "sha256-wP6P11fSjoPDm4k0IkiNfnXwO884ca5Tkzhknb53wiI=";
   };
 
-  vendorHash = "sha256-vRAmGwguHq7b/85joMidgI8T/jGoONB48sX68U4bdp4=";
+  vendorHash = "sha256-4Lrqn+V9DGucN0pHN5OVCPj8EjXlHRjwhT7kVvlRFrk=";
 
   ldflags = [
     "-s"
