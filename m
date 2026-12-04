From: "mobsenpai" <work.velocity806@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rog-control-center: fix autoStart desktop file path for asusctl 6.5.0
Date: Fri, 04 Dec 2026 18:13:53 +0000
Message-ID: <597597.patch.992f1e0b72c5@nixpkgs.nixlore.dev>
In-Reply-To: <597597@nixpkgs.nixlore.dev>
References: <597597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597597/commits/992f1e0b72c5f7d337ff196e9429ee0c108bb90b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6c1007a3fe7816945f5dc080445cde26ea1042b1)
---
 nixos/modules/programs/rog-control-center.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/rog-control-center.nix b/nixos/modules/programs/rog-control-center.nix
index 60d3a84cbc45..3c7f3d41f465 100644
--- a/nixos/modules/programs/rog-control-center.nix
+++ b/nixos/modules/programs/rog-control-center.nix
@@ -26,7 +26,7 @@ in
       pkgs.asusctl
       (lib.mkIf cfg.autoStart (
         pkgs.makeAutostartItem {
-          name = "rog-control-center";
+          name = "org.opengamingcollective.rog-control-center";
           package = pkgs.asusctl;
         }
       ))
