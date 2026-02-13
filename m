From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-loki: 3.6.5 -> 3.5.10
Date: Fri, 13 Feb 2026 04:28:50 +0000
Message-ID: <490005.patch.87cbb97ce92c@nixpkgs.nixlore.dev>
In-Reply-To: <490005@nixpkgs.nixlore.dev>
References: <490005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490005/commits/87cbb97ce92c22c937d7c9a5bcc3583414f25d28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-loki/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-loki/package.nix b/pkgs/by-name/gr/grafana-loki/package.nix
index bd2e4f118fc6..fafb4ca95ec9 100644
--- a/pkgs/by-name/gr/grafana-loki/package.nix
+++ b/pkgs/by-name/gr/grafana-loki/package.nix
@@ -12,14 +12,14 @@
 }:
 
 buildGoModule (finalAttrs: {
-  version = "3.6.5";
+  version = "3.5.10";
   pname = "grafana-loki";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "loki";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-f9YijC8MH+vPxh6N/LKQIhsSWM6uEqIyHY+5J3mu+aQ=";
+    hash = "sha256-VmcAW+FAsTNQzLjoH/J3W5qFAd8hlXw1/J4IUuig2yY=";
   };
 
   vendorHash = null;
