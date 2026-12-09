From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kube-state-metrics: 2.20.0 -> 2.21.0
Date: Wed, 09 Dec 2026 20:47:09 +0000
Message-ID: <600014.patch.dff3ee59d3d2@nixpkgs.nixlore.dev>
In-Reply-To: <600014@nixpkgs.nixlore.dev>
References: <600014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600014/commits/dff3ee59d3d2eb733ed8d89148307372d0f51577
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kube-state-metrics/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kube-state-metrics/package.nix b/pkgs/by-name/ku/kube-state-metrics/package.nix
index dd2b1046ba8f..5fd435785931 100644
--- a/pkgs/by-name/ku/kube-state-metrics/package.nix
+++ b/pkgs/by-name/ku/kube-state-metrics/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kube-state-metrics";
-  version = "2.20.0";
+  version = "2.21.0";
 
   src = fetchFromGitHub {
     owner = "kubernetes";
     repo = "kube-state-metrics";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-tgPbb7N/ZrIJqJF50kpJ5VOADSHnJ7dprxvL+J81Tjk=";
+    hash = "sha256-FvgxcRN9MHc4TX3blEZ2+tyrIc1U0kiIfxt5Qt3QsNw=";
   };
 
-  vendorHash = "sha256-RuX/E/kfVLP+8hk0ixhAZQQuj2+ZXNpquyNNduB8CAA=";
+  vendorHash = "sha256-RR7r9wwoJTBjGaICpvKatWGSXyAQK/P7PfBiZRlWyyQ=";
 
   excludedPackages = [
     "./tests/e2e"
