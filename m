From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] render-cli: 2.38.0 -> 2.41.1
Date: Fri, 04 Dec 2026 14:30:24 +0000
Message-ID: <597515.patch.adfc14697d96@nixpkgs.nixlore.dev>
In-Reply-To: <597515@nixpkgs.nixlore.dev>
References: <597515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597515/commits/adfc14697d961d8d24bf055e19684e9e44283ce4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/render-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/render-cli/package.nix b/pkgs/by-name/re/render-cli/package.nix
index 44395a3498e6..41c1c4c29f77 100644
--- a/pkgs/by-name/re/render-cli/package.nix
+++ b/pkgs/by-name/re/render-cli/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "render-cli";
-  version = "2.38.0";
+  version = "2.41.1";
 
   src = fetchFromGitHub {
     owner = "render-oss";
     repo = "cli";
     rev = "v${version}";
-    hash = "sha256-NUFuqXCz1kHWiBJ/5eXXkKmHsM5QzbanI7RyN/OXA1k=";
+    hash = "sha256-mZp2+IP21xzhmvrJd2/Y+ZdUb8dKN+rxEPIgpUacxYM=";
   };
 
-  vendorHash = "sha256-mZph3zL/07xns7eRoRB/G2j0RRrRSmttVlJqp9hUhXw=";
+  vendorHash = "sha256-Bo+8sWLZFbmeGnd/M3jA9rmK2xpGrxl1BlvTsvXT+Pc=";
 
   # Tests require network access
   doCheck = false;
