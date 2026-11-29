From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencloud-production: 7.2.5 -> 7.2.6, opencloud-production.web: 7.1.6 -> 7.1.7
Date: Sun, 29 Nov 2026 12:05:45 +0000
Message-ID: <595004.patch.d46a35f361e8@nixpkgs.nixlore.dev>
In-Reply-To: <595004@nixpkgs.nixlore.dev>
References: <595004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595004/commits/d46a35f361e88330626a2a8922dc2663be376eca
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencloud/production.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/opencloud/production.nix b/pkgs/by-name/op/opencloud/production.nix
index 111ccdc24eef..e78700e6b929 100644
--- a/pkgs/by-name/op/opencloud/production.nix
+++ b/pkgs/by-name/op/opencloud/production.nix
@@ -1,9 +1,9 @@
 import ./generic.nix {
-  version = "7.2.5";
+  version = "7.2.6";
   production = true;
-  hash = "sha256-52Zhe+dXxzOxJxIzlf1vULFFeGOl7KyybKdQwljQQvs=";
-  webVersion = "7.1.6";
-  webHash = "sha256-RFStrBPro9+lAPDrCp7bcyBbEk3GZBuNtuwmq63aJuw=";
+  hash = "sha256-2Y0+v4tFKjpiixv+LP7mhskZ9XP44s3k/shsfvk3fLc=";
+  webVersion = "7.1.7";
+  webHash = "sha256-GrsurGxOuw5XspqzSF2oexFi3pgemMEGIcpXoCap2no=";
   webPnpmDepsHash = "sha256-YEdZ5B11I6U140qam7e1TMOacRqUeINhr/TI13ddAa0=";
   idpWebPnpmDepsHash = "sha256-pQ01vBvC29B5oxDWtt7anI5QtFbvQFFBVamQtA2WTNo=";
   nixUpdateExtraArgs = [
