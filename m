From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-node-cert-exporter: 1.1.7-unstable-2025-03-10 -> node-cert-exporter-1.1.8-unstable-2025-03-10
Date: Thu, 07 May 2026 04:06:56 +0000
Message-ID: <517526.patch.855e16dd90e2@nixpkgs.nixlore.dev>
In-Reply-To: <517526@nixpkgs.nixlore.dev>
References: <517526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517526/commits/855e16dd90e2bc0418975d1a55ca3002b932f21c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-node-cert-exporter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prometheus-node-cert-exporter/package.nix b/pkgs/by-name/pr/prometheus-node-cert-exporter/package.nix
index 888089dce35a..0f5a40b1f228 100644
--- a/pkgs/by-name/pr/prometheus-node-cert-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-node-cert-exporter/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "node-cert-exporter";
-  version = "1.1.7-unstable-2025-03-10";
+  version = "node-cert-exporter-1.1.8-unstable-2025-03-10";
 
   src = fetchFromGitHub {
     owner = "amimof";
