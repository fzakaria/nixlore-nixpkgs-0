From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-tailscale-exporter: 0.7.0 -> 0.7.1
Date: Sun, 04 Oct 2026 11:17:22 +0000
Message-ID: <570127.patch.afbc05555d0c@nixpkgs.nixlore.dev>
In-Reply-To: <570127@nixpkgs.nixlore.dev>
References: <570127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570127/commits/afbc05555d0cf0c040cdcf30750cf26e738053a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-tailscale-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-tailscale-exporter/package.nix b/pkgs/by-name/pr/prometheus-tailscale-exporter/package.nix
index a4cd85f42c89..24183d2591cb 100644
--- a/pkgs/by-name/pr/prometheus-tailscale-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-tailscale-exporter/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tailscale-exporter";
-  version = "0.7.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "adinhodovic";
     repo = "tailscale-exporter";
     tag = finalAttrs.version;
-    hash = "sha256-jIXKv+JGZK7+Ml8k9WdjucngXQugPRxYYAzSbGQLJMs=";
+    hash = "sha256-gkJyd0IgdKxUx0im6EVZ5AzU9SvkIwkWgc0X1J9Oe9M=";
   };
 
-  vendorHash = "sha256-NY0tyZu+k+EaDmUvVPuRlEWon4eZ08/gONpnV+rxi+w=";
+  vendorHash = "sha256-vnHAx6S35dHyLscpSMMicswuD1ZClBW6swEvCy0AlHM=";
 
   subPackages = [
     "cmd/tailscale-exporter"
