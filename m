From: "Brian Melton-Grace" <brianmg@Brians-MacBook-Pro.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ngrok: Update download refs for ngrok, no longer use equinox.io and instead use ngrok.com
Date: Sun, 31 May 2026 20:49:30 +0000
Message-ID: <526501.patch.98715467d2a2@nixpkgs.nixlore.dev>
In-Reply-To: <526501@nixpkgs.nixlore.dev>
References: <526501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526501/commits/98715467d2a2c7c18ea55683da60dc2eed4dd62d
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngrok/update.sh     |  2 +-
 pkgs/by-name/ng/ngrok/versions.json | 12 ++++++------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ng/ngrok/update.sh b/pkgs/by-name/ng/ngrok/update.sh
index 60649faf05cb..c1042114ba2b 100755
--- a/pkgs/by-name/ng/ngrok/update.sh
+++ b/pkgs/by-name/ng/ngrok/update.sh
@@ -7,7 +7,7 @@ cd "$(dirname "${BASH_SOURCE[0]}")"
 
 get_download_info() {
     xh --json \
-        https://update.equinox.io/check \
+        https://update.ngrok-agent.com/check \
         'Accept:application/json; q=1; version=1; charset=utf-8' \
         'Content-Type:application/json; charset=utf-8' \
         app_id=app_c3U4eZcDbjV \
diff --git a/pkgs/by-name/ng/ngrok/versions.json b/pkgs/by-name/ng/ngrok/versions.json
index a481d4be6d99..80c0a8616c19 100644
--- a/pkgs/by-name/ng/ngrok/versions.json
+++ b/pkgs/by-name/ng/ngrok/versions.json
@@ -1,37 +1,37 @@
 {
   "linux-386": {
     "sys": "linux-386",
-    "url": "https://bin.equinox.io/a/nNTqdX4Ydi/ngrok-v3-3.31.0-linux-386",
+    "url": "https://bin.ngrok.com/a/nNTqdX4Ydi/ngrok-v3-3.31.0-linux-386",
     "sha256": "df57220616e209b18fad5db27ebab459b79d79431845a9f35e39f5f7b482646d",
     "version": "3.31.0"
   },
   "linux-amd64": {
     "sys": "linux-amd64",
-    "url": "https://bin.equinox.io/a/mWtsD5CQpnc/ngrok-v3-3.31.0-linux-amd64",
+    "url": "https://bin.ngrok.com/a/mWtsD5CQpnc/ngrok-v3-3.31.0-linux-amd64",
     "sha256": "1dab42535428db2a55f44abb0d14f6d9fec7f930f9346c9bd69f0cf5b6529dca",
     "version": "3.31.0"
   },
   "linux-arm": {
     "sys": "linux-arm",
-    "url": "https://bin.equinox.io/a/dDdHR6qWaFy/ngrok-v3-3.31.0-linux-arm",
+    "url": "https://bin.ngrok.com/a/dDdHR6qWaFy/ngrok-v3-3.31.0-linux-arm",
     "sha256": "e713bfc77f2fe0a1225215ce5651a3beefb27773b01f1cce442a271512ee60bd",
     "version": "3.31.0"
   },
   "linux-arm64": {
     "sys": "linux-arm64",
-    "url": "https://bin.equinox.io/a/2SEt27vYGV3/ngrok-v3-3.31.0-linux-arm64",
+    "url": "https://bin.ngrok.com/a/2SEt27vYGV3/ngrok-v3-3.31.0-linux-arm64",
     "sha256": "4bd600d663bcdec42a7d1a6f0c5a042042fecd529b9867b532bd794e62fdb9b4",
     "version": "3.31.0"
   },
   "darwin-amd64": {
     "sys": "darwin-amd64",
-    "url": "https://bin.equinox.io/a/8YrgUfMJ8FH/ngrok-v3-3.31.0-darwin-amd64",
+    "url": "https://bin.ngrok.com/a/8YrgUfMJ8FH/ngrok-v3-3.31.0-darwin-amd64",
     "sha256": "b4855f6d9b170ffe9a77393e43d1e40a4a5ce66a6906fa2cfcddaf5e05938b98",
     "version": "3.31.0"
   },
   "darwin-arm64": {
     "sys": "darwin-arm64",
-    "url": "https://bin.equinox.io/a/9XVR1UCtCce/ngrok-v3-3.31.0-darwin-arm64",
+    "url": "https://bin.ngrok.com/a/9XVR1UCtCce/ngrok-v3-3.31.0-darwin-arm64",
     "sha256": "407f7e88a57f93536d0981544d4132cdf100aa2799a5b56640ec13726febc970",
     "version": "3.31.0"
   }
