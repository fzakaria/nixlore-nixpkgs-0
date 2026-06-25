From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] chromium,chromedriver: 149.0.7827.102 -> 149.0.7827.114
Date: Thu, 25 Jun 2026 11:07:05 +0000
Message-ID: <535248.patch.c97b4597f675@nixpkgs.nixlore.dev>
In-Reply-To: <535248@nixpkgs.nixlore.dev>
References: <535248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535248/commits/c97b4597f6753eb5306c266816e664f5aaea2c18
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/06/stable-channel-update-for-desktop_01962725236.html

This update includes 28 security fixes.

CVEs:
CVE-2026-12007 CVE-2026-12008 CVE-2026-12009 CVE-2026-12010
CVE-2026-12011 CVE-2026-12012 CVE-2026-12013 CVE-2026-12014
CVE-2026-12015 CVE-2026-12016 CVE-2026-12017 CVE-2026-12018
CVE-2026-12019 CVE-2026-12020 CVE-2026-12022 CVE-2026-12023
CVE-2026-12024 CVE-2026-12025 CVE-2026-12026 CVE-2026-12027
CVE-2026-12028 CVE-2026-12029 CVE-2026-12030 CVE-2026-12031
CVE-2026-12032 CVE-2026-12033 CVE-2026-12034 CVE-2026-12035

(cherry picked from commit 307a2bf66f4d964b8f42167e5e1870ee38083af5)
---
 .../networking/browsers/chromium/info.json           | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 686a3f7aa05e..7c04bd3200c0 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -1,10 +1,10 @@
 {
   "chromium": {
-    "version": "149.0.7827.102",
+    "version": "149.0.7827.114",
     "chromedriver": {
-      "version": "149.0.7827.103",
-      "hash_darwin": "sha256-3ws6RyF5SwjRcdo4IY+MzqcaZ6214dCVV3YB4YL+h6k=",
-      "hash_darwin_aarch64": "sha256-S8/dGAlipcYXzZIEJEGAnvsu3ilqjnBb8IdXUxGrp2o="
+      "version": "149.0.7827.115",
+      "hash_darwin": "sha256-DOhM1knKphvLNyrkf0uvb9NZ3kBwSuVN5hkQLqAZR1Y=",
+      "hash_darwin_aarch64": "sha256-HXWvAjMdMMbeF8DsgFKNM+S0ZEYr2M8Wj0uUZC7tmxY="
     },
     "deps": {
       "depot_tools": {
@@ -21,8 +21,8 @@
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "112f665d98a2fe84b156c74fbea2aed742f16c15",
-        "hash": "sha256-75PYsss5Qob493WCc28XHncjFIlvUr2HQx79w5UmK/k=",
+        "rev": "5be7af702aa73ed64f47858cecc86290e42f2a20",
+        "hash": "sha256-R2vnW3Wa+REar23OhyFWzOo44F8NN9IqH7GjWJ1g1lo=",
         "recompress": true
       },
       "src/third_party/clang-format/script": {
