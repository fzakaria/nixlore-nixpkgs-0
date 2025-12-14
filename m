From: "mangoiv" <contact@mangoiv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: set postgresql package version to 16
Date: Sun, 14 Dec 2025 12:58:27 +0000
Message-ID: <470726.patch.fa05b917b757@nixpkgs.nixlore.dev>
In-Reply-To: <470726@nixpkgs.nixlore.dev>
References: <470726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470726/commits/fa05b917b757b2bbce69d79d4162bce05485e772
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7f562f73fd58e04fb0c82fbaba667a76ad1b2d40)
---
 nixos/modules/services/misc/gitlab.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index f0c21379ee3c..e34d23b187b7 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -22,7 +22,7 @@ let
     if config.services.postgresql.enable then
       config.services.postgresql.package
     else
-      pkgs.postgresql_14;
+      pkgs.postgresql_16;
 
   gitlabSocket = "${cfg.statePath}/tmp/sockets/gitlab.socket";
   gitalySocket = "${cfg.statePath}/tmp/sockets/gitaly.socket";
