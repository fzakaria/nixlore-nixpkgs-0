From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracee: 0.23.1 -> 0.23.2
Date: Fri, 18 Jul 2025 15:44:49 +0000
Message-ID: <426421.patch.b1355eb7ca5e@nixpkgs.nixlore.dev>
In-Reply-To: <426421@nixpkgs.nixlore.dev>
References: <426421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426421/commits/b1355eb7ca5e79990e13f0867c1bfc45d7f0292f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracee/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tracee/package.nix b/pkgs/by-name/tr/tracee/package.nix
index 8d31cd035687..96157a06f1e7 100644
--- a/pkgs/by-name/tr/tracee/package.nix
+++ b/pkgs/by-name/tr/tracee/package.nix
@@ -19,7 +19,7 @@
 
 buildGoModule rec {
   pname = "tracee";
-  version = "0.23.1";
+  version = "0.23.2";
 
   # src = /home/tim/repos/tracee;
   src = fetchFromGitHub {
@@ -27,7 +27,7 @@ buildGoModule rec {
     repo = "tracee";
     # project has branches and tags of the same name
     tag = "v${version}";
-    hash = "sha256-9uP0yoW+xRYv7wHuCfUMU8B2oTQjiSW5p/Ty76ni2wo=";
+    hash = "sha256-Rf1pa9e6t002ltg40xZZVpE5OL9Vl02Xcn2Ux0To408=";
   };
   vendorHash = "sha256-2+4UN9WB6eGzedogy5dMvhHj1x5VeUUkDM0Z28wKQgM=";
 
