From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] double-entry-generator: 2.15.1 -> 2.16.0
Date: Tue, 13 Oct 2026 22:20:33 +0000
Message-ID: <573798.patch.bd12681ef34f@nixpkgs.nixlore.dev>
In-Reply-To: <573798@nixpkgs.nixlore.dev>
References: <573798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573798/commits/bd12681ef34f76be5cebe088a17df43447afc18c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/double-entry-generator/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/double-entry-generator/package.nix b/pkgs/by-name/do/double-entry-generator/package.nix
index 14f7b4273d5c..455b4616b5ba 100644
--- a/pkgs/by-name/do/double-entry-generator/package.nix
+++ b/pkgs/by-name/do/double-entry-generator/package.nix
@@ -6,15 +6,15 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "double-entry-generator";
-  version = "2.15.1";
+  version = "2.16.0";
   src = fetchFromGitHub {
     owner = "deb-sig";
     repo = "double-entry-generator";
-    hash = "sha256-lOV62FOqenL/vggYrR2vgKtSu5JSmDf3ofRS39co2fk=";
+    hash = "sha256-ZX8V1GgaYI21M0tXByWh9PUx6e9z0QFniF02wGw2hi0=";
     rev = "v${finalAttrs.version}";
   };
 
-  vendorHash = "sha256-aOzqxXGBjrIZcE0GfnPC3B3GrbSUgkvimkzLTcthspM=";
+  vendorHash = "sha256-7KcoC/cIIkTaIvhOsDvM8HVKLHMs6rVxJtl/a8LYWz8=";
 
   excludedPackages = [ "hack" ];
 
