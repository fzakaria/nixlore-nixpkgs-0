From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] juju: 4.0.16 -> 4.0.17
Date: Tue, 08 Dec 2026 00:20:19 +0000
Message-ID: <599024.patch.1c13fb0b2738@nixpkgs.nixlore.dev>
In-Reply-To: <599024@nixpkgs.nixlore.dev>
References: <599024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599024/commits/1c13fb0b273811cda190ec45755e421f1870110c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/juju/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ju/juju/package.nix b/pkgs/by-name/ju/juju/package.nix
index e3990a3c5c54..2f36479dd179 100644
--- a/pkgs/by-name/ju/juju/package.nix
+++ b/pkgs/by-name/ju/juju/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "juju";
-  version = "4.0.16";
+  version = "4.0.17";
 
   src = fetchFromGitHub {
     owner = "juju";
     repo = "juju";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-JS/hLd6s5L8H78aj+ROZtjHuPysxO8kd/QmrrEPxsls=";
+    hash = "sha256-D1NoAnuldtLccByBbyp69uxWWy+8ggvphJJ9msbLKb0=";
   };
 
-  vendorHash = "sha256-PVatDTls9w4K3+ilSGO0JK4Cr6/1497GdJ3nYlIEZvE=";
+  vendorHash = "sha256-xMmuzFEgujiWOOnVrJmj9k/VUG/Oobbe8gNrPrdqCK4=";
 
   subPackages = [
     "cmd/juju"
