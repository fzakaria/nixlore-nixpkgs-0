From: "Cameron Brown" <me@cbrxyz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildkite-agent-metrics: 5.12.2 -> 5.12.3
Date: Sat, 23 May 2026 02:15:54 +0000
Message-ID: <523210.patch.4c06d98fbecd@nixpkgs.nixlore.dev>
In-Reply-To: <523210@nixpkgs.nixlore.dev>
References: <523210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523210/commits/4c06d98fbecd35f4450deccd3819a02784ce74ba
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildkite-agent-metrics/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buildkite-agent-metrics/package.nix b/pkgs/by-name/bu/buildkite-agent-metrics/package.nix
index b3ca179f9280..07416741c1ed 100644
--- a/pkgs/by-name/bu/buildkite-agent-metrics/package.nix
+++ b/pkgs/by-name/bu/buildkite-agent-metrics/package.nix
@@ -5,7 +5,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "buildkite-agent-metrics";
-  version = "5.12.2";
+  version = "5.12.3";
 
   __darwinAllowLocalNetworking = true;
 
@@ -18,7 +18,7 @@ buildGoModule (finalAttrs: {
     owner = "buildkite";
     repo = "buildkite-agent-metrics";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-O/6YGxX7sJEaqmMMzOPxkiIWJs1VRa+tgZ2w8UjfoKk=";
+    hash = "sha256-h6RPAqRNCcsT49d+D+q3FShoPZK4z7e8JCkB1FOHgNY=";
   };
 
   vendorHash = "sha256-2os2V1iyw1k6XwX2wLz0abMnu+X5p+Aqau7ajC3JIRc=";
@@ -35,5 +35,6 @@ buildGoModule (finalAttrs: {
     description = "Command-line tool (and Lambda) for collecting Buildkite agent metrics";
     homepage = "https://github.com/buildkite/buildkite-agent-metrics";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cbrxyz ];
   };
 })
