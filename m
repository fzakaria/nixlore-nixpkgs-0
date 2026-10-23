From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildkite-agent-metrics: 5.12.4 -> 5.13.0
Date: Fri, 23 Oct 2026 00:47:21 +0000
Message-ID: <577590.patch.d02712a9c4cd@nixpkgs.nixlore.dev>
In-Reply-To: <577590@nixpkgs.nixlore.dev>
References: <577590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577590/commits/d02712a9c4cd1e811677526dc30cc744dd584f4f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildkite-agent-metrics/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/buildkite-agent-metrics/package.nix b/pkgs/by-name/bu/buildkite-agent-metrics/package.nix
index ff7e56eda33f..cf7f07a2e3d4 100644
--- a/pkgs/by-name/bu/buildkite-agent-metrics/package.nix
+++ b/pkgs/by-name/bu/buildkite-agent-metrics/package.nix
@@ -5,7 +5,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "buildkite-agent-metrics";
-  version = "5.12.4";
+  version = "5.13.0";
 
   __darwinAllowLocalNetworking = true;
 
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "buildkite";
     repo = "buildkite-agent-metrics";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-0pQhybD6RREqpB6Fa4L5HnPb54mh0QEylqHhl6mgGSQ=";
+    hash = "sha256-mO+exMGQMHZUpwT5IqlDcLdYL+e0Fo+2/arhHFjixZI=";
   };
 
-  vendorHash = "sha256-kaObR5j6vsqRnU2jP4hJjC+Ek8X5v82T0AJsiHx6lvc=";
+  vendorHash = "sha256-r2QeG5/6IOMhr+f53Xn3ehJ59+ZsOgW2oFfkJT04u6w=";
 
   # This is a Google Cloud Function and is not needed for compiling the binary
   excludedPackages = [ "./cloud_function" ];
