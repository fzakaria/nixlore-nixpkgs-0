From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ungoogled-chromium: 157.0.8103.38-1 -> 157.0.8103.50-1
Date: Tue, 10 Nov 2026 20:09:02 +0000
Message-ID: <586355.patch.cad7b20a91b6@nixpkgs.nixlore.dev>
In-Reply-To: <586355@nixpkgs.nixlore.dev>
References: <586355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586355/commits/cad7b20a91b647657b3753e9dc007e6b353a9fc4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/11/stable-channel-update-for-desktop_018223192.html

This update includes 9 security fixes. Google is aware that an exploit
for CVE-2026-125350 exists in the wild.

CVEs:
CVE-2026-125345 CVE-2026-125347 CVE-2026-125343 CVE-2026-125348
CVE-2026-125344 CVE-2026-125346 CVE-2026-125350 CVE-2026-125349
CVE-2026-125342

(cherry picked from commit e9bbba62163fc5e612f13d71cf17c62ac8ad1b95)
---
 .../networking/browsers/chromium/info.json             | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 01846ae55d0e..c3ab66da5044 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -868,7 +868,7 @@
     }
   },
   "ungoogled-chromium": {
-    "version": "157.0.8103.38",
+    "version": "157.0.8103.50",
     "deps": {
       "depot_tools": {
         "rev": "96b9c092c0cdaa9f1ec87b0af777ec85977dee91",
@@ -880,16 +880,16 @@
         "hash": "sha256-NOgASZ0XgcDCKozZ2Qdt7/D4c91t3KxZbjACT8zR/OA="
       },
       "ungoogled-patches": {
-        "rev": "157.0.8103.38-1",
-        "hash": "sha256-gJcCBZO4HgphCX3nOEBaTrmsyHs+qE24rz/rxbPdVpw="
+        "rev": "157.0.8103.50-1",
+        "hash": "sha256-PxBWk9LSzmgD+9bPMRMFa4tcqANsUV8h7be6bJpwFNQ="
       },
       "npmHash": "sha256-P7EOD/Tsur9/R6/lYSMxPjzwWaje10VepIZUUQo3dU0="
     },
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "a733b5afbb3ba618844ff8876b89ad1a774b2f18",
-        "hash": "sha256-Edfnsq63i16gsrT77OjDQ1VGhZG5zpLB+6yO8MVzz6w=",
+        "rev": "049750111b1e5c11565c792b2aeed5541f332bad",
+        "hash": "sha256-pjYAkdCV6RGrV7IjXk7snxAwfsvWuSSp+8CXYxKtdsg=",
         "recompress": true
       },
       "src/third_party/clang-format/script": {
