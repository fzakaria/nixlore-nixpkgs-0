From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] infrastructure-agent: 1.80.5 -> 2.1.3
Date: Sun, 15 Nov 2026 02:25:28 +0000
Message-ID: <588441.patch.09aeae663433@nixpkgs.nixlore.dev>
In-Reply-To: <588441@nixpkgs.nixlore.dev>
References: <588441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588441/commits/09aeae663433863a7a0d09ddd00296e4d1e9595a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/infrastructure-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/infrastructure-agent/package.nix b/pkgs/by-name/in/infrastructure-agent/package.nix
index bb906290a6b2..0b0870f3508e 100644
--- a/pkgs/by-name/in/infrastructure-agent/package.nix
+++ b/pkgs/by-name/in/infrastructure-agent/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "infrastructure-agent";
-  version = "1.80.5";
+  version = "2.1.3";
 
   src = fetchFromGitHub {
     owner = "newrelic";
     repo = "infrastructure-agent";
     rev = finalAttrs.version;
-    hash = "sha256-X9x/EPB6GIkVIGcT+YLf1hzp6/zArJPI7WyENMzPziY=";
+    hash = "sha256-vtGpyWlBoWMQ0mHukzNMMjhQ0iEjaKu1w+dtxayPNJs=";
   };
 
-  vendorHash = "sha256-RW0C7eec++KRZ1GeNZw8hU47ZMaFTv6s5VhPjr2rYGA=";
+  vendorHash = "sha256-DeQiYKqsFG2IodmgZEKmJsCsxJzdKH1cDHz1nwX3sKo=";
 
   ldflags = [
     "-s"
