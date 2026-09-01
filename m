From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.251 -> 2.1.252
Date: Tue, 01 Sep 2026 05:43:26 +0000
Message-ID: <558682.patch.916a623ce71b@nixpkgs.nixlore.dev>
In-Reply-To: <558682@nixpkgs.nixlore.dev>
References: <558682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558682/commits/916a623ce71b65a46d93cb9337806c988d45d9e1
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5)
Claude-Session: https://claude.ai/code/session_01W7yiXrvm9TPKZz2h1MiZKE
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 49 +++++++++----------
 1 file changed, 23 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index d75aac6294a6..fea245fb7512 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,62 +1,59 @@
 {
-  "version": "2.1.251",
-  "commit": "37534ac596d80cefb02d272f036adba4ba055d2c",
-  "buildDate": "2026-08-28T15:10:11Z",
+  "version": "2.1.252",
+  "commit": "c0778c45886d8f1ed8bd5e7c972b8507d299a548",
+  "buildDate": "2026-08-31T16:12:23Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "210734be9179176b23affc9c73e052c05ca592b953cc6e010e3e0e2902050b51",
-      "size": 64283955,
+      "checksum": "53476b25cd9916c2f160d8ac6f48161b86b3308fa665a114337f6ee5578276ae",
+      "size": 64300730,
       "bundle": {
-        "checksum": "5876dfd928b5a79fe88ec57f83b7d4570f45e2f53d350b92d5b0486589682eff",
-        "size": 64288372
+        "checksum": "303daadb7cf34455c8bc8af252b9f5004fc5ea01bb64ae1482f24045af079e51",
+        "size": 64299363
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "963c354c27be8b26cf79002cb3ae3047c5845ac606ca5200e942c51fc334319d",
-      "size": 68304834,
+      "checksum": "395526e6fe4c1b97fa08dff9a7013675262f6fe00733f625bbe71c18b68c7b6f",
+      "size": 68321275,
       "bundle": {
-        "checksum": "b2561617e3aac9cd17c91b63dea9491739ec0b285bdff645c2d65f96d754532d",
-        "size": 68308558
+        "checksum": "a492c91914d04f8da66b5eb7f74e070d6a23f7cd101294016d849d9d40ab1d82",
+        "size": 68323136
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "f346c1c7928584f276d6c9d55a5c03271b9c10b19039fc5758902038188056ff",
-      "size": 73724308
+      "checksum": "e552998b7324dd382ad5634d28071de6de1e51ffa8e6a6b92c7001d37806e84d",
+      "size": 73736040
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "dd621ed8ba147167e710b4aa365f63c3b88e9558883a2fa5871b5e2a9d03606d",
-      "size": 74367641
+      "checksum": "7b57ceaca9f1c7f79f5b197ea06d555f0d6cc09b1b30fb2d9d9f2c1232ef5cbc",
+      "size": 74368021
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "f30748ee286e154fbdb96810481fd1cfe37e424cb0f1d8a839322a6ef28d9467",
-      "size": 72202451
+      "checksum": "c366c4eb4ce682167345a7b0f7f4d53361b4a09a81c188b99362a01fff874a06",
+      "size": 72215510
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "44ce287c5c05a3f01b13c88b2fe591ada447db025ffd1a5bfb9b6000ca53175a",
-      "size": 72859628
+      "checksum": "122b2ae818d6a93c77b8452c7e7331fdcea58b8551b7219308a8f8764d2b81ab",
+      "size": 72880945
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "af850d03d36de22b414ff4ccc314b37c58fc95c13ea2975051e42f14dcf62832",
-      "size": 76778696
+      "checksum": "23b4a70b5c3261e8f8d52274846b8cf48d839b9ef9457490b9dd795f333e1fc0",
+      "size": 76787430
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "411b5bf888a6bd75293a58c88edffa2f45f85b1d8aedd73054b90b697d653f66",
-      "size": 73553174
+      "checksum": "069a0eef1fda76371dbe149c05138f41f59aa25d65888e40c8af127d5f3ae887",
+      "size": 73564585
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.212",
-      "0.3.214",
-      "0.3.215",
       "0.3.216",
       "0.3.217",
       "0.3.218",
