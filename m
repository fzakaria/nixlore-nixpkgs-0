From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workout-tracker: 2.11.0 -> 2.12.0
Date: Tue, 08 Dec 2026 20:33:54 +0000
Message-ID: <599562.patch.d302dfa3a579@nixpkgs.nixlore.dev>
In-Reply-To: <599562@nixpkgs.nixlore.dev>
References: <599562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599562/commits/d302dfa3a57968773a99fcaf5c36c092ea3403c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/workout-tracker/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wo/workout-tracker/package.nix b/pkgs/by-name/wo/workout-tracker/package.nix
index ffc0c5d73db0..a0ac630eee1d 100644
--- a/pkgs/by-name/wo/workout-tracker/package.nix
+++ b/pkgs/by-name/wo/workout-tracker/package.nix
@@ -8,19 +8,19 @@
 }:
 let
   pname = "workout-tracker";
-  version = "2.11.0";
+  version = "2.12.0";
 
   src = fetchFromGitHub {
     owner = "jovandeginste";
     repo = "workout-tracker";
     tag = "v${version}";
-    hash = "sha256-GGaoV9dk15OD2pKv5hcNe7vB/hktx3fsK9VIVeQylnY=";
+    hash = "sha256-X7YrWr31NiOZ1Wz7K7PENLgzJE8Us1qrs0GodaBGL30=";
   };
 
   assets = buildNpmPackage {
     pname = "${pname}-assets";
     inherit version src;
-    npmDepsHash = "sha256-zpqxhDBdLOdTk0uwJNpDGd/bWQE0CMiTQO9XkpkGZTE=";
+    npmDepsHash = "sha256-XA8NQx5seRfMBCFZfr+7kP2HNNkU0uy4MtmzGsedTKo=";
     makeCacheWritable = true;
     postPatch = ''
       cd frontend
@@ -35,7 +35,7 @@ in
 buildGoModule {
   inherit pname version src;
 
-  vendorHash = "sha256-EYrAv3cd4WiA1k6s+C1I4yiv3IEfawHM5gBSNc7dFHo=";
+  vendorHash = "sha256-a9Ni9xOXq7Dq4kUPJdorXF/ocCi6DK5iMFObH6I8hds=";
 
   postPatch = ''
     rm -r assets
