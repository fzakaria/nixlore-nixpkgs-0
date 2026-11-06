From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] batman-adv: 2026.3 -> 2026.4
Date: Fri, 06 Nov 2026 13:58:11 +0000
Message-ID: <584027.patch.267cfa9d6540@nixpkgs.nixlore.dev>
In-Reply-To: <584027@nixpkgs.nixlore.dev>
References: <584027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584027/commits/267cfa9d6540c95d2ec1fe1ffe353ee3bbc0b121
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.open-mesh.org/news/130
(cherry picked from commit 1b415b0250451307a40d07850ec7543e31ff84c3)
---
 pkgs/os-specific/linux/batman-adv/version.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/batman-adv/version.nix b/pkgs/os-specific/linux/batman-adv/version.nix
index e37fc221b31c..2231e1b2ecf4 100644
--- a/pkgs/os-specific/linux/batman-adv/version.nix
+++ b/pkgs/os-specific/linux/batman-adv/version.nix
@@ -1,16 +1,16 @@
 {
-  version = "2026.3";
+  version = "2026.4";
 
-  minKernelVersion = "5.15";
+  minKernelVersion = "5.18";
 
   # To get these, run:
   #
   # ```
-  # for tool in alfred batctl batman-adv; do nix-prefetch-url https://downloads.open-mesh.org/batman/releases/batman-adv-2026.3/$tool-2026.3.tar.gz --type sha256 | xargs nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri; done
+  # for tool in alfred batctl batman-adv; do nix-prefetch-url https://downloads.open-mesh.org/batman/releases/batman-adv-2026.4/$tool-2026.4.tar.gz --type sha256 | xargs nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri; done
   # ```
   sha256 = {
-    alfred = "sha256-H4FQVIGqSIjpcRazdPKVOqQsJdoQYphGciadxZG7BDE=";
-    batctl = "sha256-LIRD+uezRxpQCDf4z7vCt7urYC5DzoxhsQBWDewdnuA=";
-    batman-adv = "sha256-w1JOfY8Uh4agUmVKexCQ45R0bTpx7l1lf5ht168WF2I=";
+    alfred = "sha256-nR9ceEYI0Pjw26W0YB9cPFzR7etsZx/jISsI+FX9cKk=";
+    batctl = "sha256-otqlAdMGrPMGIZQiietlGi8XTyDnFPcDWdKfsyuqLTM=";
+    batman-adv = "sha256-AihI5FDjrOKedRDu/A+Hbk98eAvVJzbvLIA1np4zOiA=";
   };
 }
