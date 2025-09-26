From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud30: 30.0.15 -> 30.0.16
Date: Fri, 26 Sep 2025 17:10:31 +0000
Message-ID: <446403.patch.d886bdb20621@nixpkgs.nixlore.dev>
In-Reply-To: <446403@nixpkgs.nixlore.dev>
References: <446403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446403/commits/d886bdb2062132b661f77e35c9fc3b0fb51e1d78
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ae4aff04a2111c26e24bf442aaa3388b80666263)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index a44df25032d7..002457487b45 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -59,8 +59,8 @@ let
 in
 {
   nextcloud30 = generic {
-    version = "30.0.15";
-    hash = "sha256-8zVS0xhel60aX+V6Sf4rVaNh3I5Pkl+xK1kgR9Hw5qU=";
+    version = "30.0.16";
+    hash = "sha256-YjbUrna8REq7U0lLN4AxWheqxUrxtC4+/gzGvRnf8zA=";
     packages = nextcloud30Packages;
   };
 
