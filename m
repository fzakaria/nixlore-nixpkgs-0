From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nextcloud33: 33.0.6 -> 33.0.7
Date: Sun, 26 Jul 2026 07:57:21 +0000
Message-ID: <545874.patch.49e8f6bcf4f1@nixpkgs.nixlore.dev>
In-Reply-To: <545874@nixpkgs.nixlore.dev>
References: <545874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545874/commits/49e8f6bcf4f1307f2997a80b2ca36de69e080874
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/nextcloud/server/releases/tag/v33.0.7
(cherry picked from commit fea8410e613b28ae5bdc83e8aab8fbb182987540)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index efb94743d206..5588427279e5 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -63,8 +63,8 @@ in
   };
 
   nextcloud33 = generic {
-    version = "33.0.6";
-    hash = "sha256-eRghpVAplE3gQxnPyvysSujn71a0zR78JjG/MLedFt4=";
+    version = "33.0.7";
+    hash = "sha256-uuGoL8u/TWmZTS1Y1OgVFm+/T+1a06VRIfOM4H7emRM=";
     packages = nextcloud33Packages;
   };
 
