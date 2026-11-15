From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] instawow: 7.3.0 -> 7.3.1
Date: Sun, 15 Nov 2026 17:26:33 +0000
Message-ID: <588675.patch.9d6491b12682@nixpkgs.nixlore.dev>
In-Reply-To: <588675@nixpkgs.nixlore.dev>
References: <588675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588675/commits/9d6491b126829b9176e58d1c57b6257b560026d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/instawow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/instawow/package.nix b/pkgs/by-name/in/instawow/package.nix
index 987f2e473272..06f7d1e2aa4b 100644
--- a/pkgs/by-name/in/instawow/package.nix
+++ b/pkgs/by-name/in/instawow/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "instawow";
-  version = "7.3.0";
+  version = "7.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "layday";
     repo = "instawow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NJDx1eUj+0Vq61lmR0y8R+H6sV8ajUFIpBrWzw2vATA=";
+    hash = "sha256-rlhzbq5wRhGX67XIkuADb3VwMzquCzEGaSkQNspIH9I=";
   };
 
   # No .git dir available in nix build
