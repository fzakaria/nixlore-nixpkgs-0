From: "Mirko Lenz" <mirko@mirkolenz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] claude-code: 2.1.245 -> 2.1.251
Date: Wed, 26 Aug 2026 08:35:38 +0000
Message-ID: <556673.patch.ad46ff82a382@nixpkgs.nixlore.dev>
In-Reply-To: <556673@nixpkgs.nixlore.dev>
References: <556673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556673/commits/ad46ff82a3823651e933f39dcacda353cbeca97c
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 50 +++++++++----------
 1 file changed, 23 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index a3163ccfadf1..d75aac6294a6 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,63 +1,59 @@
 {
-  "version": "2.1.245",
-  "commit": "28b7e8c41235a9e2fcb24248e60c4cc2d29c853a",
-  "buildDate": "2026-08-25T04:10:59Z",
+  "version": "2.1.251",
+  "commit": "37534ac596d80cefb02d272f036adba4ba055d2c",
+  "buildDate": "2026-08-28T15:10:11Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "2fcaad2a263142d718bef1802f096d0a6485678d24af373a2aba990375f330d9",
-      "size": 76482671,
+      "checksum": "210734be9179176b23affc9c73e052c05ca592b953cc6e010e3e0e2902050b51",
+      "size": 64283955,
       "bundle": {
-        "checksum": "bc9a9b736151e143c43067e4b8a52a7d09ebe51da28c0531eb11545dfe816d45",
-        "size": 76483812
+        "checksum": "5876dfd928b5a79fe88ec57f83b7d4570f45e2f53d350b92d5b0486589682eff",
+        "size": 64288372
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "0cf787c9abba73569f1b20df7709703b48319c8b816f29cbdef6919670a7d8f0",
-      "size": 80306963,
+      "checksum": "963c354c27be8b26cf79002cb3ae3047c5845ac606ca5200e942c51fc334319d",
+      "size": 68304834,
       "bundle": {
-        "checksum": "d8ca0b4b84bcdc355c778ed14e353949b3688d8140f4eeae1029b13db4a4a188",
-        "size": 80311603
+        "checksum": "b2561617e3aac9cd17c91b63dea9491739ec0b285bdff645c2d65f96d754532d",
+        "size": 68308558
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "01f6f7535d0d90322f60305ef748ecef8767eb662c31e5357b87481b8df5599c",
-      "size": 83546630
+      "checksum": "f346c1c7928584f276d6c9d55a5c03271b9c10b19039fc5758902038188056ff",
+      "size": 73724308
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "11fa8433b06d700f1555ebbac1f1b7b25cb48cd202bac1147be766340dca14dd",
-      "size": 85457200
+      "checksum": "dd621ed8ba147167e710b4aa365f63c3b88e9558883a2fa5871b5e2a9d03606d",
+      "size": 74367641
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "533cc6a65a87f5fe458345fa6c31ff3197a3a5bb960cc4765667306049bab7e3",
-      "size": 83134954
+      "checksum": "f30748ee286e154fbdb96810481fd1cfe37e424cb0f1d8a839322a6ef28d9467",
+      "size": 72202451
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "fe584dde417877d995638ccd181c145dc352ac3d1625b7fda331849d2104179e",
-      "size": 84426135
+      "checksum": "44ce287c5c05a3f01b13c88b2fe591ada447db025ffd1a5bfb9b6000ca53175a",
+      "size": 72859628
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "752236e50aebdd764d869c8b5632b1aab87cce67a09baa473d663f78a2ffdffe",
-      "size": 87024225
+      "checksum": "af850d03d36de22b414ff4ccc314b37c58fc95c13ea2975051e42f14dcf62832",
+      "size": 76778696
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "e81e7e1219fbef1695e5f1d1cee8fb603df10f6357c6ed1fa5fc22ea3e011405",
-      "size": 83140027
+      "checksum": "411b5bf888a6bd75293a58c88edffa2f45f85b1d8aedd73054b90b697d653f66",
+      "size": 73553174
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.208",
-      "0.3.209",
-      "0.3.210",
-      "0.3.211",
       "0.3.212",
       "0.3.214",
       "0.3.215",
