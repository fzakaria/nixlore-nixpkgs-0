From: "bstanderline" <153822813+bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zabbix70: 7.0.27 -> 7.0.28
Date: Wed, 08 Jul 2026 11:56:38 +0000
Message-ID: <539577.patch.23833ae369ad@nixpkgs.nixlore.dev>
In-Reply-To: <539577@nixpkgs.nixlore.dev>
References: <539577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539577/commits/23833ae369add8108c5b95e4dcb3ccd70016b215
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 20dc14103676b1113118a9f179a1c4d5b9ac2d9b)
---
 pkgs/servers/monitoring/zabbix/versions.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
index b83e4076bb08..d2404b18e61d 100644
--- a/pkgs/servers/monitoring/zabbix/versions.nix
+++ b/pkgs/servers/monitoring/zabbix/versions.nix
@@ -4,8 +4,8 @@ generic: {
     hash = "sha256-uouF3zlrg76SFpxk7EAn1+HsedZzGG/0gcKqqOUka+w=";
   };
   v70 = generic {
-    version = "7.0.27";
-    hash = "sha256-FeTCM+Zch5IoJNAautYk80Eou7SvAhp1446Jto4T6FE=";
+    version = "7.0.28";
+    hash = "sha256-AgomSaRQpkLD10V361g+wXX0vYXr4sPTnt45lIfh2jM=";
   };
   v60 = generic {
     version = "6.0.47";
