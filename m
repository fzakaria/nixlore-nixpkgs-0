From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencloud-production: 7.2.4 -> 7.2.5, opencloud-production.web: 7.1.5 -> 7.1.6
Date: Sat, 14 Nov 2026 12:44:39 +0000
Message-ID: <588150.patch.6d8b5e358d3a@nixpkgs.nixlore.dev>
In-Reply-To: <588150@nixpkgs.nixlore.dev>
References: <588150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588150/commits/6d8b5e358d3a5fcad3b62ca819dda71e83ea9d93
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencloud/production.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/opencloud/production.nix b/pkgs/by-name/op/opencloud/production.nix
index ce620142c106..111ccdc24eef 100644
--- a/pkgs/by-name/op/opencloud/production.nix
+++ b/pkgs/by-name/op/opencloud/production.nix
@@ -1,9 +1,9 @@
 import ./generic.nix {
-  version = "7.2.4";
+  version = "7.2.5";
   production = true;
-  hash = "sha256-X/4m5inB1cPRbUtolOk5sGUuK940GxEf6eVLUIngijQ=";
-  webVersion = "7.1.5";
-  webHash = "sha256-nTjFR9VZuP1w1dXvStMv7/6hV+V9FUKWjUGse1tdCFE=";
+  hash = "sha256-52Zhe+dXxzOxJxIzlf1vULFFeGOl7KyybKdQwljQQvs=";
+  webVersion = "7.1.6";
+  webHash = "sha256-RFStrBPro9+lAPDrCp7bcyBbEk3GZBuNtuwmq63aJuw=";
   webPnpmDepsHash = "sha256-YEdZ5B11I6U140qam7e1TMOacRqUeINhr/TI13ddAa0=";
   idpWebPnpmDepsHash = "sha256-pQ01vBvC29B5oxDWtt7anI5QtFbvQFFBVamQtA2WTNo=";
   nixUpdateExtraArgs = [
