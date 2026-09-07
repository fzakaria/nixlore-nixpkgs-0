From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_02/18]_yaziPlugins.chmod:_0-unstable-2026-08-19_?= =?utf-8?q?=E2=86=92_0-unstable-2026-09-01?=
Date: Mon, 07 Sep 2026 08:14:19 +0000
Message-ID: <560797.patch.693908d553d1@nixpkgs.nixlore.dev>
In-Reply-To: <560797@nixpkgs.nixlore.dev>
References: <560797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560797/commits/693908d553d11f3a41bad7180e2603b1cbed536e
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/213f300c234499e580b139e18321f7ce989d0bae...4dc7f1b6458c2578f4494f10d468c68c1082214f
---
 pkgs/by-name/ya/yazi/plugins/chmod/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/chmod/default.nix b/pkgs/by-name/ya/yazi/plugins/chmod/default.nix
index b060ddb5fa6c..cd25812554a8 100644
--- a/pkgs/by-name/ya/yazi/plugins/chmod/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/chmod/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "chmod.yazi";
-  version = "0-unstable-2026-08-19";
+  version = "0-unstable-2026-09-01";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "213f300c234499e580b139e18321f7ce989d0bae";
-    hash = "sha256-tpIaEus7E9ELs+GBNBEklzADtjaPETuxYtzZqQhwMCI=";
+    rev = "4dc7f1b6458c2578f4494f10d468c68c1082214f";
+    hash = "sha256-BSAOkL4H4LVMbTRFv4kzGGRpLgtKkfNTEsDH2EQ219Q=";
   };
 
   meta = {
