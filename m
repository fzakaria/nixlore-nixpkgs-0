From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-cloudflare-exporter: 0.3.0 -> 0.5.0
Date: Fri, 11 Dec 2026 03:25:29 +0000
Message-ID: <600605.patch.4c7f03fc5193@nixpkgs.nixlore.dev>
In-Reply-To: <600605@nixpkgs.nixlore.dev>
References: <600605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600605/commits/4c7f03fc519341526ac1d6b4e63469af6312eadf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-cloudflare-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-cloudflare-exporter/package.nix b/pkgs/by-name/pr/prometheus-cloudflare-exporter/package.nix
index 48413d45efc0..6b52bf08d1a7 100644
--- a/pkgs/by-name/pr/prometheus-cloudflare-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-cloudflare-exporter/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "cloudflare-exporter";
-  version = "0.3.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "lablabs";
     repo = "cloudflare-exporter";
     tag = "cloudflare-exporter-${version}";
-    sha256 = "sha256-rfnAGBuY6HoWzZkYp9u+Ee3xhWb6Se2RkkSIWBvjUYY=";
+    sha256 = "sha256-BEy63jPJObkpmDnDvVYiDONxKVMRr3I02kfzp00t/nI=";
   };
 
   vendorHash = "sha256-v8qw4Cofw0vOrEg5oo9YtRabXMrjpQ+tI4l+A43JllA=";
