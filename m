From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fla-core: 0.6.0 -> 0.6.1
Date: Fri, 11 Dec 2026 11:43:09 +0000
Message-ID: <600746.patch.a0f3460a876d@nixpkgs.nixlore.dev>
In-Reply-To: <600746@nixpkgs.nixlore.dev>
References: <600746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600746/commits/a0f3460a876de9a1e442ec65647d4a684f9e626f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fla-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fla-core/default.nix b/pkgs/development/python-modules/fla-core/default.nix
index 6ef49fc2e6e8..56b434e05d55 100644
--- a/pkgs/development/python-modules/fla-core/default.nix
+++ b/pkgs/development/python-modules/fla-core/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fla-core";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fla-org";
     repo = "flash-linear-attention";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S09FoA3t1xnFKLimzqqcUKOJpuWHLXwq6dk3SIO1q9c=";
+    hash = "sha256-5zYE0KZyCcJ8oMTC7JM7O8SfGHquI14sjoobFtDplXo=";
   };
 
   # Upstream publishes two packages from the same repo: fla-core (fla/{ops,modules,utils}) and
