From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chromium,chromedriver: 151.0.7922.137 -> 151.0.7922.169
Date: Wed, 19 Aug 2026 23:52:17 +0000
Message-ID: <554525.patch.d253fc6e3459@nixpkgs.nixlore.dev>
In-Reply-To: <554525@nixpkgs.nixlore.dev>
References: <554525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554525/commits/d253fc6e34596b448bce411b80304c0ef9358cfc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/08/stable-channel-update-for-desktop_0826575033.html

This update includes 15 security fixes.

CVEs:
CVE-2026-76034 CVE-2026-76036 CVE-2026-76033 CVE-2026-76037
CVE-2026-76044 CVE-2026-76039 CVE-2026-76040 CVE-2026-76035
CVE-2026-76042 CVE-2026-76046 CVE-2026-76043 CVE-2026-76041
CVE-2026-76047 CVE-2026-76038 CVE-2026-76045

(cherry picked from commit de3a505f98e54be724a95d72a34c8a4c7304c15e)
---
 .../networking/browsers/chromium/info.json    | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 26ca26ba96be..cb35c5703183 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -1,10 +1,10 @@
 {
   "chromium": {
-    "version": "151.0.7922.137",
+    "version": "151.0.7922.169",
     "chromedriver": {
-      "version": "151.0.7922.138",
-      "hash_darwin": "sha256-SW+gKW+GuPwVrJwFdFw6WmECOVXzfRT6tWCIRHoYrok=",
-      "hash_darwin_aarch64": "sha256-qUVhQo3JTPU5MP0RkVSAyk3iQTy/MWvE7Kab1BoI+Vg="
+      "version": "151.0.7922.170",
+      "hash_darwin": "sha256-DpYk2U4zCxM+eHNThABQhtp5SN09ntQKpQL9Fh0aQ8I=",
+      "hash_darwin_aarch64": "sha256-UO/M1Mh1nDDKqHNPBxeVd0CXX24xiIpVBA/bNNa8s3M="
     },
     "deps": {
       "depot_tools": {
@@ -21,8 +21,8 @@
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "8f5d36bc16f57115aeeff34baf4ad6aa964d509c",
-        "hash": "sha256-OSqLGAnfiGRVC4RRMnjXFx0JvKh2qY+9zlf2xJZT19Q=",
+        "rev": "4b1c7520055f77780fe76d89bb89b76e4d19f64c",
+        "hash": "sha256-Esamlwf17X1PzJsQRRcIJ4QwA0qHD3vslQwzdAbGJxk=",
         "recompress": true
       },
       "src/third_party/clang-format/script": {
@@ -92,8 +92,8 @@
       },
       "src/third_party/angle": {
         "url": "https://chromium.googlesource.com/angle/angle.git",
-        "rev": "a17d5224d83f6018eb6a21a644ad9ef86eac475d",
-        "hash": "sha256-oXjtHByC3KrLgG3by6OdvID4ViM+2AnSft+fcspbNG0="
+        "rev": "a17d6c8e92696bc78bcbdaf56fc197ebd0cc1fde",
+        "hash": "sha256-lz8BqENfeHI31L1EOHWlCcE+tANVwuZVrqVDYXMjqQU="
       },
       "src/third_party/angle/third_party/glmark2/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glmark2/glmark2",
@@ -137,8 +137,8 @@
       },
       "src/third_party/dawn": {
         "url": "https://dawn.googlesource.com/dawn.git",
-        "rev": "48d9737ff728e6211290d591b203a44cb77a2cc5",
-        "hash": "sha256-OZkgORs2BdFc4tbKD6gUAzqOA/BQ2K3al1p7zggSv0Q="
+        "rev": "29256ad98530582b82d1d6b76bae8354f1565e74",
+        "hash": "sha256-7fh6g+xTrmqa1flbs2NTdiQiaj8N3LShIx3GeqqbZq0="
       },
       "src/third_party/dawn/third_party/glfw3/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glfw/glfw",
@@ -657,8 +657,8 @@
       },
       "src/third_party/skia": {
         "url": "https://skia.googlesource.com/skia.git",
-        "rev": "66cca05ab345fb894cc80ed412e2fa79f687f5d9",
-        "hash": "sha256-lDMn7ReDCdGKGmypIZszE29DWGFebJemFPluKZYeg7k="
+        "rev": "7ad44b72c93c242f96f2563edb566439fe816c0a",
+        "hash": "sha256-hCMg8otfjZU/zzlLZT4ywLFAU1HbXymSTqr7BfQcu5E="
       },
       "src/third_party/smhasher/src": {
         "url": "https://chromium.googlesource.com/external/smhasher.git",
@@ -827,8 +827,8 @@
       },
       "src/v8": {
         "url": "https://chromium.googlesource.com/v8/v8.git",
-        "rev": "00c2754b59cf5f79b323950c63b07cfb1a8377d4",
-        "hash": "sha256-dXWiFX049YVnrtNdEznEiwT8lDyGJn9BEehB2yhCxqI="
+        "rev": "dccfc345769bb723321ce10168d8084f7f9ac9f7",
+        "hash": "sha256-uyS4w15ppEOxv/FKsdtGDzSIER5bqZtHPic6eKTIVDM="
       },
       "src/agents/shared": {
         "url": "https://chromium.googlesource.com/chromium/agents.git",
