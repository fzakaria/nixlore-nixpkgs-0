From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_05/18]_yaziPlugins.git:_0-unstable-2026-08-19_=E2=86=92_?= =?utf-8?q?0-unstable-2026-09-01?=
Date: Mon, 07 Sep 2026 08:14:22 +0000
Message-ID: <560797.patch.4be2f9f27c3d@nixpkgs.nixlore.dev>
In-Reply-To: <560797@nixpkgs.nixlore.dev>
References: <560797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560797/commits/4be2f9f27c3db0ddfd86d0cde7bc2f0cd0191e92
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/efa4d79da8ada35380ede5788d3f3b0ee9f70306...4dc7f1b6458c2578f4494f10d468c68c1082214f
---
 pkgs/by-name/ya/yazi/plugins/git/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/git/default.nix b/pkgs/by-name/ya/yazi/plugins/git/default.nix
index 94a113ea91fd..b80975f318e8 100644
--- a/pkgs/by-name/ya/yazi/plugins/git/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/git/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "git.yazi";
-  version = "0-unstable-2026-08-19";
+  version = "0-unstable-2026-09-01";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "efa4d79da8ada35380ede5788d3f3b0ee9f70306";
-    hash = "sha256-uRjuzA58DtxKW8kpTpe0pM54cAnyu5zQoPxJUeiSKL0=";
+    rev = "4dc7f1b6458c2578f4494f10d468c68c1082214f";
+    hash = "sha256-BSAOkL4H4LVMbTRFv4kzGGRpLgtKkfNTEsDH2EQ219Q=";
   };
 
   meta = {
