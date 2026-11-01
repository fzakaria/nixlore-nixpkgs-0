From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hasura-cli: 2.50.0 -> 2.51.9
Date: Sun, 01 Nov 2026 19:48:36 +0000
Message-ID: <581899.patch.5e161e36eb0f@nixpkgs.nixlore.dev>
In-Reply-To: <581899@nixpkgs.nixlore.dev>
References: <581899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581899/commits/5e161e36eb0f421a7253a3ac981773a9eaa297e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hasura-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/hasura-cli/package.nix b/pkgs/by-name/ha/hasura-cli/package.nix
index 6c08927cb0b0..29b72a3f093a 100644
--- a/pkgs/by-name/ha/hasura-cli/package.nix
+++ b/pkgs/by-name/ha/hasura-cli/package.nix
@@ -6,19 +6,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "hasura";
-  version = "2.50.0";
+  version = "2.51.9";
 
   src = fetchFromGitHub {
     owner = "hasura";
     repo = "graphql-engine";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-LnkX3JrpEM/MmLmENqrOJ2tAZ1EVxFfFO3GNqBNJF+w=";
+    sha256 = "sha256-fj+60/gZV2VZrXqWIxwF4nVbMqF5EpIVdBAXSFz4K3U=";
   };
   modRoot = "./cli";
 
   subPackages = [ "cmd/hasura" ];
 
-  vendorHash = "sha256-vFYcomypn+3JFK7OnSqaH8CR+R4SjMpzQiFo7xLxkUQ=";
+  vendorHash = "sha256-RQJAOGzpVq1n+3aEDnnkgvq7EAre9JhBSRAIDqn6jUo=";
 
   doCheck = false;
 
