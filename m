From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nextcloud34: 34.0.1 -> 34.0.2
Date: Sun, 26 Jul 2026 07:57:22 +0000
Message-ID: <545874.patch.e21a3725cb37@nixpkgs.nixlore.dev>
In-Reply-To: <545874@nixpkgs.nixlore.dev>
References: <545874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545874/commits/e21a3725cb37af9915694e97f08dd6610d050fea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/nextcloud-releases/server/releases/tag/v34.0.2
(cherry picked from commit e85527a6d3b9611a291e42f309c437cedf1ad59b)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 5588427279e5..2866bac3edee 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -69,8 +69,8 @@ in
   };
 
   nextcloud34 = generic {
-    version = "34.0.1";
-    hash = "sha256-BOnDL8P+Ofa2qKGJFe9a/SgKVrSn90Thj1+i7/+8SmM=";
+    version = "34.0.2";
+    hash = "sha256-Qc4x3xLMgQkMPQf+DouQveYckrGK6A5NZIutQ9eZEQE=";
     packages = nextcloud34Packages;
   };
 
