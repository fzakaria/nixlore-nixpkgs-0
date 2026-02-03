From: "zspher" <66728045+zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.puffer: 1.0.0 -> 1.1.0
Date: Tue, 03 Feb 2026 21:29:41 +0000
Message-ID: <486689.patch.cc06e785fa3d@nixpkgs.nixlore.dev>
In-Reply-To: <486689@nixpkgs.nixlore.dev>
References: <486689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486689/commits/cc06e785fa3d644bc20f4e9e3132ce233f5b5535
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/puffer.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/fish/plugins/puffer.nix b/pkgs/shells/fish/plugins/puffer.nix
index 107191ca52e6..88cf92b1440e 100644
--- a/pkgs/shells/fish/plugins/puffer.nix
+++ b/pkgs/shells/fish/plugins/puffer.nix
@@ -6,13 +6,13 @@
 
 buildFishPlugin rec {
   pname = "puffer";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "nickeb96";
     repo = "puffer-fish";
     rev = "v${version}";
-    hash = "sha256-2niYj0NLfmVIQguuGTA7RrPIcorJEPkxhH6Dhcy+6Bk=";
+    hash = "sha256-MdeegvBu/AqvaMu0g1UHKBvfb6SHUiTUiA62h87r/Xg=";
   };
 
   meta = {
