From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chromium,chromedriver: 157.0.8103.38 -> 157.0.8103.50
Date: Tue, 10 Nov 2026 20:09:01 +0000
Message-ID: <586355.patch.d498986d1d82@nixpkgs.nixlore.dev>
In-Reply-To: <586355@nixpkgs.nixlore.dev>
References: <586355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586355/commits/d498986d1d82d131fd5385fba6d175fae6a65bce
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

(cherry picked from commit 5ad2ac78a91e3bc9ba794547f0857d43a26ed6b2)
---
 .../networking/browsers/chromium/info.json           | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index e00ae91aca0c..01846ae55d0e 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -1,10 +1,10 @@
 {
   "chromium": {
-    "version": "157.0.8103.38",
+    "version": "157.0.8103.50",
     "chromedriver": {
-      "version": "157.0.8103.39",
-      "hash_darwin": "sha256-YzciiEYrOV6zgReC39Sm4f1BV3HktSi0VTz/drlB5Fk=",
-      "hash_darwin_aarch64": "sha256-DeSSoqtdEO0wvS2LEAejtGOku5PooRPX509LZ2BOq7Y="
+      "version": "157.0.8103.51",
+      "hash_darwin": "sha256-HHNi4pTrJKKYWVQfHPUFVygdgKFVG4K3u36WqTu9O/8=",
+      "hash_darwin_aarch64": "sha256-a5/73pGV4HGjfmIIOc25+1Wt9VUFR9lhTJODgNf3y+s="
     },
     "deps": {
       "depot_tools": {
@@ -21,8 +21,8 @@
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
