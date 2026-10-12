From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opencloud-production: 7.2.3 -> 7.2.4
Date: Mon, 12 Oct 2026 07:02:19 +0000
Message-ID: <573083.patch.81e9e207d48d@nixpkgs.nixlore.dev>
In-Reply-To: <573083@nixpkgs.nixlore.dev>
References: <573083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573083/commits/81e9e207d48d333b8723d9d6db432a030b5c073d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencloud/production.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/opencloud/production.nix b/pkgs/by-name/op/opencloud/production.nix
index 82cfab6702a5..ce620142c106 100644
--- a/pkgs/by-name/op/opencloud/production.nix
+++ b/pkgs/by-name/op/opencloud/production.nix
@@ -1,9 +1,9 @@
 import ./generic.nix {
-  version = "7.2.3";
+  version = "7.2.4";
   production = true;
-  hash = "sha256-5wmXBLO6wmlBRu0FWDGMzFipRSARyK2LED1BR0Vwnt0=";
-  webVersion = "7.1.4";
-  webHash = "sha256-Wg4VGweWBiTRGDRIbe4spFQB1MEC25zXZBAIa4+YttY=";
+  hash = "sha256-X/4m5inB1cPRbUtolOk5sGUuK940GxEf6eVLUIngijQ=";
+  webVersion = "7.1.5";
+  webHash = "sha256-nTjFR9VZuP1w1dXvStMv7/6hV+V9FUKWjUGse1tdCFE=";
   webPnpmDepsHash = "sha256-YEdZ5B11I6U140qam7e1TMOacRqUeINhr/TI13ddAa0=";
   idpWebPnpmDepsHash = "sha256-pQ01vBvC29B5oxDWtt7anI5QtFbvQFFBVamQtA2WTNo=";
   nixUpdateExtraArgs = [
