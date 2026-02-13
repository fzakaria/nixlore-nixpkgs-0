From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nextcloud31: 31.0.13 -> 31.0.14
Date: Fri, 13 Feb 2026 14:47:56 +0000
Message-ID: <490129.patch.d30603f3573a@nixpkgs.nixlore.dev>
In-Reply-To: <490129@nixpkgs.nixlore.dev>
References: <490129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490129/commits/d30603f3573a9d2b1970f03aaac592803d73d46e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/nextcloud-releases/server/releases/tag/v31.0.13
(cherry picked from commit ccaf1a10b51da149d30135186a5f0803ef5c0665)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 6dcffd02e67f..f6a162c4fc15 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -53,8 +53,8 @@ let
 in
 {
   nextcloud31 = generic {
-    version = "31.0.13";
-    hash = "sha256-kt8INpRn6Bwj1/2Zevt1bq5Ezkfv8MhcXU0nIS6+KD4=";
+    version = "31.0.14";
+    hash = "sha256-0JZessv2gQV0PLvm7vQEyJCSz5LEDa7iycuc9u32NhM=";
     packages = nextcloud31Packages;
   };
 
