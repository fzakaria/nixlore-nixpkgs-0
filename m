From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balena-cli: 25.2.44 -> 25.3.2
Date: Sun, 06 Dec 2026 21:58:33 +0000
Message-ID: <598480.patch.d237f06bd872@nixpkgs.nixlore.dev>
In-Reply-To: <598480@nixpkgs.nixlore.dev>
References: <598480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598480/commits/d237f06bd87264083329168fc0039b562a349433
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balena-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
index d0423645dd11..11b544400533 100644
--- a/pkgs/by-name/ba/balena-cli/package.nix
+++ b/pkgs/by-name/ba/balena-cli/package.nix
@@ -13,16 +13,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "balena-cli";
-  version = "25.2.44";
+  version = "25.3.2";
 
   src = fetchFromGitHub {
     owner = "balena-io";
     repo = "balena-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OqNVx1+dc5FljalQYGQKZmxXPzGOk6ceFuJI+lCPivk=";
+    hash = "sha256-rxBBfiTFZlUKT7Mo6sz13IL3+hJOEQEqK32aMh9ukCs=";
   };
 
-  npmDepsHash = "sha256-lcFYbJmSJt2aDQ/ZmyNqRLgHBZoSsk1e/q6LR9wSfgg=";
+  npmDepsHash = "sha256-1417gLxcZYjCjeOeNNI1KCpKzzjFtwxjW6LAtuelSiU=";
 
   makeCacheWritable = true;
 
