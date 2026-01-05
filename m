From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] kdePackages: Gear 25.12.1 -> 25.12.2
Date: Mon, 05 Jan 2026 06:00:39 +0000
Message-ID: <477048.patch.20a16756810d@nixpkgs.nixlore.dev>
In-Reply-To: <477048@nixpkgs.nixlore.dev>
References: <477048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477048/commits/20a16756810d109c46e17c60d4444e87d94e61e0
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/akonadi-search/default.nix |    2 +-
 pkgs/kde/generated/sources/gear.json     | 1494 +++++++++++-----------
 2 files changed, 748 insertions(+), 748 deletions(-)

diff --git a/pkgs/kde/gear/akonadi-search/default.nix b/pkgs/kde/gear/akonadi-search/default.nix
index 03b37bb7bc7e..66ebc5ba9c18 100644
--- a/pkgs/kde/gear/akonadi-search/default.nix
+++ b/pkgs/kde/gear/akonadi-search/default.nix
@@ -16,7 +16,7 @@ mkKdeDerivation rec {
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version cargoRoot;
     src = sources.${pname};
-    hash = "sha256-hdm4LfQcs4TTfBLzlZYJ0uzqfLxMXuYQExLGJg81W2U=";
+    hash = "sha256-F9m2+WSrxjQgFDJ+//GCnMvzUD6734IGqnw7sRYIwTU=";
   };
 
   extraNativeBuildInputs = [
diff --git a/pkgs/kde/generated/sources/gear.json b/pkgs/kde/generated/sources/gear.json
index 92d13d79708f..5971f693fc73 100644
--- a/pkgs/kde/generated/sources/gear.json
+++ b/pkgs/kde/generated/sources/gear.json
@@ -1,1247 +1,1247 @@
 {
   "accessibility-inspector": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/accessibility-inspector-25.12.1.tar.xz",
-    "hash": "sha256-GiSkrqOflUVoEfgpKttF34IuqbB7faXpXzQtyzB3Z3U="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/accessibility-inspector-25.12.2.tar.xz",
+    "hash": "sha256-vDFFF92roXI8NhTfZNisOIlDb18ctRE/b3yNjtaa+ls="
   },
   "akonadi": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/akonadi-25.12.1.tar.xz",
-    "hash": "sha256-+g/5AH4PsYA5EaLxpc2t8r8/cUhFpYOHK3h/e1JxT/A="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/akonadi-25.12.2.tar.xz",
+    "hash": "sha256-Qa0GJBtieCRbw4VKGJ4JHdETBF1aFEkCXQOlRN5MO9M="
   },
   "akonadi-calendar": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/akonadi-calendar-25.12.1.tar.xz",
-    "hash": "sha256-pCeJu/Fo3kPukoUoOJd/JZIhjran+mSQzv+LRBdnH6I="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/akonadi-calendar-25.12.2.tar.xz",
+    "hash": "sha256-7FpUQNmosgD1AY4jtSxDKfpAGtNUCIEr5KD0tF+3enU="
   },
   "akonadi-calendar-tools": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/akonadi-calendar-tools-25.12.1.tar.xz",
-    "hash": "sha256-Nq7/d1jnIrenkaCIEs8+9OGYOfPaRuAilQEToZPrCLM="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/akonadi-calendar-tools-25.12.2.tar.xz",
+    "hash": "sha256-9qkqGoHjkwIMxEp7ag52NG3f9t7esr/0Arg6aSFtwJ4="
   },
   "akonadi-contacts": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/akonadi-contacts-25.12.1.tar.xz",
-    "hash": "sha256-Y266oE5bKGFCq1dJopNVBK+fkXpGgS+JVq6jp+YZ5P8="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/akonadi-contacts-25.12.2.tar.xz",
+    "hash": "sha256-+k1rlRQ0ePfUSJfGjDPuDwMEJvJdhWcEW5BMKgLrNoY="
   },
   "akonadi-import-wizard": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/akonadi-import-wizard-25.12.1.tar.xz",
-    "hash": "sha256-LtuPv/TKI/uvVHEM2CSlrFoPTvRNGr1r2SVS31U0qzQ="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/akonadi-import-wizard-25.12.2.tar.xz",
+    "hash": "sha256-3VmIl9m4+SUGQyA6ByM05/OcwlQhZdc8X6lOegmQOrs="
   },
   "akonadi-mime": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/akonadi-mime-25.12.1.tar.xz",
-    "hash": "sha256-Nhn5G/UQRnG86W/sKXRuB+v7u+gFWUdnI8jvhEyPB5g="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/akonadi-mime-25.12.2.tar.xz",
+    "hash": "sha256-rXRWzM2tllvHWGE28/EiC4OvB0azBaGIC+tXFMv2o4k="
   },
   "akonadi-search": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/akonadi-search-25.12.1.tar.xz",
-    "hash": "sha256-lApKECVFi49HPcswsZxkSUaQAycr+79qTzp1KFRxgSY="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/akonadi-search-25.12.2.tar.xz",
+    "hash": "sha256-gygJT3Je1GA+Iwm/OB0aQHuqOAMuFX8udCHzxT4uIc4="
   },
   "akonadiconsole": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/akonadiconsole-25.12.1.tar.xz",
-    "hash": "sha256-9F88balMqGnxjoyJEj3/GGp3fefLU6j0rVgJDP3dUvI="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/akonadiconsole-25.12.2.tar.xz",
+    "hash": "sha256-tb74BvUl7Nz03GFoVcF5yAIatONskkOV48y9z7aPB9U="
   },
   "akregator": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/akregator-25.12.1.tar.xz",
-    "hash": "sha256-hcHFl5nPc9FdNmoJthYvZPAT3SUxpPJGzgN5GMLQ8es="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/akregator-25.12.2.tar.xz",
+    "hash": "sha256-rr2x6ZTWHqRH4jiA64N6SqDfyhzAXve8IjxAYMvXb9g="
   },
   "alligator": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/alligator-25.12.1.tar.xz",
-    "hash": "sha256-IVisJiWxPvxD8Gqkaq0qdenEqS5BbYJQGPybgFndo18="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/alligator-25.12.2.tar.xz",
+    "hash": "sha256-Qx+6Yh6siGJ0lTmKVnsPVZB6O9BzCdK8M5ydIFPUvag="
   },
   "analitza": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/analitza-25.12.1.tar.xz",
-    "hash": "sha256-hFXHWTOZZpxCBzJRPG2Q88WVsNBjFgkmPUqgUbo49/4="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/analitza-25.12.2.tar.xz",
+    "hash": "sha256-WRiYaSetaCD5uqU7TZNblFDdr1edAV+l1Em58+9wxa4="
   },
   "angelfish": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/angelfish-25.12.1.tar.xz",
-    "hash": "sha256-k9AjDQwnOMd4LLUJYjuOa3EGlQsQo6+JHMGCBkCCP04="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/angelfish-25.12.2.tar.xz",
+    "hash": "sha256-2rvqaWetdhSvyfkoEb5RxwhWSvRmV+j9Wge6dSyPeF4="
   },
   "arianna": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/arianna-25.12.1.tar.xz",
-    "hash": "sha256-x2nuOoXthe7BZRFVUTxhdk+5C0WLnnSLr8x80QL4cVg="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/arianna-25.12.2.tar.xz",
+    "hash": "sha256-XtxLfsVW0bZA0UXLfJU54y7K3QFoNrxbWP3WaSsYLe8="
   },
   "ark": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/ark-25.12.1.tar.xz",
-    "hash": "sha256-6ZYf/fqQiVnOxl1ENXLLjM7aqNYmUfKl9tcs+Vr/J/4="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/ark-25.12.2.tar.xz",
+    "hash": "sha256-q9c1CRTGWnY8rFE81nn2NVVbYYwd8YOzMRNPezIppHg="
   },
   "artikulate": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/artikulate-25.12.1.tar.xz",
-    "hash": "sha256-3gihG8elq0O5GzjFA1JNNWpuPe6waLM6/XAFKdv/rEE="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/artikulate-25.12.2.tar.xz",
+    "hash": "sha256-aAYvrQOKh2jXgfh+Sh4wupl8eHcN0pcTS4CSpgFeViA="
   },
   "audex": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/audex-25.12.1.tar.xz",
-    "hash": "sha256-358Y0L/O9aDzLHWzd++FXc6ZmiUkPYHNA9YTh3xvlPM="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/audex-25.12.2.tar.xz",
+    "hash": "sha256-gOw9SPUrxEdQ61ZtJ+7bsMmZd5Ec+SnOH426UuhPQiU="
   },
   "audiocd-kio": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/audiocd-kio-25.12.1.tar.xz",
-    "hash": "sha256-eWAe14jFc55c8YnrR6aLA5SXXtREHu35avA9C3t7Phg="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/audiocd-kio-25.12.2.tar.xz",
+    "hash": "sha256-GbBdrZTeW+TqX53/c210xY7MvektT3xiScCdkjOeVJA="
   },
   "audiotube": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/audiotube-25.12.1.tar.xz",
-    "hash": "sha256-VUnCrc+He/dod2pP/IOUWnalGaQiszd1i0r6lvnBfKc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/audiotube-25.12.2.tar.xz",
+    "hash": "sha256-ESuz+0KZIgZf8vK8jfNLRIVucmDaHQ59PIa0s67wXbU="
   },
   "baloo-widgets": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/baloo-widgets-25.12.1.tar.xz",
-    "hash": "sha256-ZlqVCG8pEwVNWmYElOV94w+HfP5I1g8iSyHDGx6+MGk="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/baloo-widgets-25.12.2.tar.xz",
+    "hash": "sha256-YGrWJG+r/ZuRotRYx1jDIpc8Rr830VobLaCFaMPSqyM="
   },
   "blinken": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/blinken-25.12.1.tar.xz",
-    "hash": "sha256-8Qgsxhbw78LNE2amFCTrTHiZAKb9BSUO/oygWOMwkr4="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/blinken-25.12.2.tar.xz",
+    "hash": "sha256-uOyaqXTiyMy9ManFul/Wdsd+txzj3+QOXmKX7jJt9ao="
   },
   "bomber": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/bomber-25.12.1.tar.xz",
-    "hash": "sha256-iKcCn5WZNCg4DK3VSZhks47Mc00c+XAWFbIKwtadWiY="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/bomber-25.12.2.tar.xz",
+    "hash": "sha256-pPjVdOlLUDjsGdVAfo9EvAscaY0DNFiwMUiscR/9XyU="
   },
   "bovo": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/bovo-25.12.1.tar.xz",
-    "hash": "sha256-ylussBRAja5TuxhVVOaYfKwnC8QKURIQpnSp3d9LR/U="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/bovo-25.12.2.tar.xz",
+    "hash": "sha256-Kx2TIJHpchBVOKqXW/Lm93l7tYrP6UxwvsPQ7ZHtIhY="
   },
   "calendarsupport": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/calendarsupport-25.12.1.tar.xz",
-    "hash": "sha256-lhIEZslv13i+aoXIm2A2ZesXgXxjiFgh3RJZHHV2yAg="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/calendarsupport-25.12.2.tar.xz",
+    "hash": "sha256-yohpWTbmTQGsvzRHa3IV8XlqNmuWzEOJCj4+GjMguS0="
   },
   "calindori": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/calindori-25.12.1.tar.xz",
-    "hash": "sha256-1b4uulsFFlIF1eUUOoAwqeEjPKST/8KpHqI8heJM7SY="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/calindori-25.12.2.tar.xz",
+    "hash": "sha256-ZEhsE2R8NeYWLqZCxur4ucxRbL/c4P0d7fTtatUjPh0="
   },
   "calligra": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/calligra-25.12.1.tar.xz",
-    "hash": "sha256-ufgqS6Ck+fB1ECGSvTM9Q9lKMoTJRxQ5zDx5/ecd6IY="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/calligra-25.12.2.tar.xz",
+    "hash": "sha256-8poYvdlsPQCagFbpxgEQxNZc7TCnHXzZduOghJtAq7A="
   },
   "cantor": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/cantor-25.12.1.tar.xz",
-    "hash": "sha256-7LGGvZIZMJjve8YvqT+YDAANi3vPPEVqB0NqHRSM9ek="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/cantor-25.12.2.tar.xz",
+    "hash": "sha256-1yFSUT71/Nk8Ug/y3B1Lbey93x576Yy4EbRltXlyuCM="
   },
   "colord-kde": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/colord-kde-25.12.1.tar.xz",
-    "hash": "sha256-98Ip664MauXXnR74LA/cuOwpqEy4Tc7RGSr2Knc/l/g="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/colord-kde-25.12.2.tar.xz",
+    "hash": "sha256-b8JCv/eK0MVn98GCzC693PUXvyXvObJ+EeOTcEMM//8="
   },
   "dolphin": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/dolphin-25.12.1.tar.xz",
-    "hash": "sha256-hjFTJ0IhdaSD4+/GH35//5VNT3YO/c//X4cTo9ENtmQ="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/dolphin-25.12.2.tar.xz",
+    "hash": "sha256-kcgj3k0cbI+uXdo9TlzAO2usiX/goHxXGE3/Z1UZxjU="
   },
   "dolphin-plugins": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/dolphin-plugins-25.12.1.tar.xz",
-    "hash": "sha256-w213Vq/dMoa/YfQYQSIgPCDto7zvxLIDsnsFOVxFnOc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/dolphin-plugins-25.12.2.tar.xz",
+    "hash": "sha256-OsRO6a1klbLlZhLM0qGUCwVYRoXtM8ukkMSE9eX5pqY="
   },
   "dragon": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/dragon-25.12.1.tar.xz",
-    "hash": "sha256-9/dRpLbL8/GwKvwhXs/qMdDL6sTH6K3W5QoMvq//CUg="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/dragon-25.12.2.tar.xz",
+    "hash": "sha256-BVh3GkulROthWb1dEw6OYES6spVrQX9n9mGCQvO9pDs="
   },
   "elisa": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/elisa-25.12.1.tar.xz",
-    "hash": "sha256-dtPc7682YMg42dV1HULrnbL4TDB8YncHExlHgu4AGp4="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/elisa-25.12.2.tar.xz",
+    "hash": "sha256-5kuS1iICtaXSu7fQSKBqxjP7/iHMivnuRvGZHpfmdLc="
   },
   "eventviews": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/eventviews-25.12.1.tar.xz",
-    "hash": "sha256-TGEEHECg2u96w2xrYEEHLws0zPVIgyMXgVSTWs19hzM="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/eventviews-25.12.2.tar.xz",
+    "hash": "sha256-DkRj49ERfsD+9hA2E6mIhFNjFXra7FRjpxUdMzdSBu4="
   },
   "falkon": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/falkon-25.12.1.tar.xz",
-    "hash": "sha256-Zc9oI4vIr6T6YZKnAa1IedSbRDNk+k4tEcTHH7ZVdbs="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/falkon-25.12.2.tar.xz",
+    "hash": "sha256-/IT9lBtWP8wV9IJ8wqVySbVJz2oHPfGSXoW9D87eykw="
   },
   "ffmpegthumbs": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/ffmpegthumbs-25.12.1.tar.xz",
-    "hash": "sha256-q4JDPP2i+yh2fnud4J6ktrb20aujZ+n8d9789FF0jF8="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/ffmpegthumbs-25.12.2.tar.xz",
+    "hash": "sha256-GAWYCbqo0lJbIJiPkXbQEK6HWHA5F8bK/YGZvpZbxEY="
   },
   "filelight": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/filelight-25.12.1.tar.xz",
-    "hash": "sha256-yGG6wATJ5H7nSxNHsWz1FJixtQgZ4wHQJ7ijF8orNuo="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/filelight-25.12.2.tar.xz",
+    "hash": "sha256-6cC6MTbK9OBI3crcHmD8z/1FWHbonnU2lL8MkL8vTuA="
   },
   "francis": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/francis-25.12.1.tar.xz",
-    "hash": "sha256-TQf6X73t996iGjy33NN5MXsLxQEp/Z0VKagPjVNH8mk="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/francis-25.12.2.tar.xz",
+    "hash": "sha256-Os/3CouGhHOGJ/LcIEmBVuwpBkIt/8gIxRTevgaJRPg="
   },
   "ghostwriter": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/ghostwriter-25.12.1.tar.xz",
-    "hash": "sha256-3IskzUiNu8ftPC1+zDerR15prA1lxM/dgzop9BeZeSw="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/ghostwriter-25.12.2.tar.xz",
+    "hash": "sha256-Nl/ep2aRUvIkJx7eaMfFD1siDM4m5DEEgv7X6MQg3pU="
   },
   "granatier": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/granatier-25.12.1.tar.xz",
-    "hash": "sha256-p9opRpUznqy1JzZH+qRatvaQDfq/ZrtWOMaYHRV9wtI="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/granatier-25.12.2.tar.xz",
+    "hash": "sha256-7Cl5Jc9E5e1HRAyuXhBAXQzLC11HM3LQ+jmd155aShA="
   },
   "grantlee-editor": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/grantlee-editor-25.12.1.tar.xz",
-    "hash": "sha256-BV+Qq92GGNGThhrwDCscJPcEWP1SHXAnGKJY+f4lMmE="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/grantlee-editor-25.12.2.tar.xz",
+    "hash": "sha256-6IIIdkXbmLrVSr0sj4vgdb7oeLJQUYhPEYbyyLIPYmo="
   },
   "grantleetheme": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/grantleetheme-25.12.1.tar.xz",
-    "hash": "sha256-HK9Sa5MSf7NTumINZBnoVUxcxvuNU0VGTPUsTSFemM8="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/grantleetheme-25.12.2.tar.xz",
+    "hash": "sha256-qUaWId1ix7vO7bOQ4Z9HTA8manVF1Toct2N/Y8CMZCc="
   },
   "gwenview": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/gwenview-25.12.1.tar.xz",
-    "hash": "sha256-av+f3/2zvDLdeDhxxIC1PU+8kRuoPVqkFLkcIraTkvw="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/gwenview-25.12.2.tar.xz",
+    "hash": "sha256-DmPXBUFo6azzZpYVgtD1Eh4a9rxYxYuaIgZapl3mg/s="
   },
   "incidenceeditor": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/incidenceeditor-25.12.1.tar.xz",
-    "hash": "sha256-mhIcrdXnmzbcv5NIfBps5cjhOXtdOTjJYKjYMIdyrNQ="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/incidenceeditor-25.12.2.tar.xz",
+    "hash": "sha256-6gsX9205OvCDYfVcV/HuyGb1aoUY+vHg4zeVV8FcyMM="
   },
   "isoimagewriter": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/isoimagewriter-25.12.1.tar.xz",
-    "hash": "sha256-yxUSha3K5wkjKOzq1vK+Zr/acdVHXRqOt8NxRisjrMg="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/isoimagewriter-25.12.2.tar.xz",
+    "hash": "sha256-p6H4PEgfWCnHbatEcoR3jvSSV4Z0+SSnJ09KME9pTN4="
   },
   "itinerary": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/itinerary-25.12.1.tar.xz",
-    "hash": "sha256-YUZK09BoDebX0qftNHFWOCRkETuTYtfpvZSrmTN/zGw="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/itinerary-25.12.2.tar.xz",
+    "hash": "sha256-uAPHoL2+NXWWFXKlyTEPirBvOT+nlEgKI2uVQsw8Mrw="
   },
   "juk": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/juk-25.12.1.tar.xz",
-    "hash": "sha256-irBLPlg3gYap+V/Ah581dg4lk+05cwdupe7fq5pCyt4="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/juk-25.12.2.tar.xz",
+    "hash": "sha256-DbBS4Xlq4W2zq1HLopc7kaiKguCneDvgx/7QPP0+xac="
   },
   "k3b": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/k3b-25.12.1.tar.xz",
-    "hash": "sha256-fTryOChbEpo2h3EhsuTP0FcgcqtmAa2heLKWH1K7SW4="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/k3b-25.12.2.tar.xz",
+    "hash": "sha256-Ub2B6ZhmegfBJQMMhltr3I/DFWvGsDlFOYxfEIMQljQ="
   },
   "kaccounts-integration": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kaccounts-integration-25.12.1.tar.xz",
-    "hash": "sha256-pElCboSbBWJiJYXRGhL4tAe7+c06mICDto8Xpldye0U="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kaccounts-integration-25.12.2.tar.xz",
+    "hash": "sha256-bzs9W2MK0RUEJZgtEmZxgHXEGVgLsPgogkUko4DIWqU="
   },
   "kaccounts-providers": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kaccounts-providers-25.12.1.tar.xz",
-    "hash": "sha256-Loupc0XyJpeMbPNJD6R5eoQpjoHS1OXpWGWSFRfl6qs="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kaccounts-providers-25.12.2.tar.xz",
+    "hash": "sha256-8s8FbWJEx35yclbrEbqy/nM8x/QdwuqYbUvu82csP8w="
   },
   "kaddressbook": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kaddressbook-25.12.1.tar.xz",
-    "hash": "sha256-WMnG/sLZix2hO71jU6UvgKBMsOWIPi+q3GE5EpGlFjQ="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kaddressbook-25.12.2.tar.xz",
+    "hash": "sha256-Wz55B2rbFXNwy9O7oBacg4I5sVxpH2rsRImbgf3o8KI="
   },
   "kajongg": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kajongg-25.12.1.tar.xz",
-    "hash": "sha256-QQIQV1r3EtjN9S5djV/ZdraeL7l5aw3Wzp4tdiAv+qg="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kajongg-25.12.2.tar.xz",
+    "hash": "sha256-BfpnRVxiawH9MnEUU4AJ+su9OB9jfncUTnuBwoV4njE="
   },
   "kalarm": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kalarm-25.12.1.tar.xz",
-    "hash": "sha256-w0X58EGa4xHUs8CNsaP/v0n3RzcofVPyMlLe8+kVfN0="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kalarm-25.12.2.tar.xz",
+    "hash": "sha256-RV8umYeQhRv7m/UvA0nH/mzmfDgCiXj6tSKvf+3LDj0="
   },
   "kalgebra": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kalgebra-25.12.1.tar.xz",
-    "hash": "sha256-5lhHxRiA2byGo5cyJsbr68KuFNaWrqS8lwS4fspVeZ0="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kalgebra-25.12.2.tar.xz",
+    "hash": "sha256-aVpowavQ9J7j+9d3cY0NQRJAe1uZqLeHlt8znyqkCEA="
   },
   "kalk": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kalk-25.12.1.tar.xz",
-    "hash": "sha256-Uv9qA0lzWxcwypMrkvkUL1InN24RZ1n+dcWkIvnbRsA="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kalk-25.12.2.tar.xz",
+    "hash": "sha256-M2rLcX3etNY3E5CW0Ji1Gc34l7PgchM+sBPdaBLwvh0="
   },
   "kalm": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kalm-25.12.1.tar.xz",
-    "hash": "sha256-QrGcYCGdRsGUW6AYxmcRWF9z61tSV2nPK1qsDU5oj+s="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kalm-25.12.2.tar.xz",
+    "hash": "sha256-WuQ92vTxv4xwKcrHfV5CzBFF8roOpITXjFGEa9Qbepc="
   },
   "kalzium": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kalzium-25.12.1.tar.xz",
-    "hash": "sha256-pi6LRvqownM3zwqy2cYCqNDzXAxkHRek5/Kv9uHkuMI="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kalzium-25.12.2.tar.xz",
+    "hash": "sha256-sU2xAoD9QlOJD2LcuqovM52WYAvNOLnB0rSjATdgqY0="
   },
   "kamera": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kamera-25.12.1.tar.xz",
-    "hash": "sha256-AdIqwnx9xXXGaou4ls6j27WHYa7c/g6IUhiCJAmIK/g="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kamera-25.12.2.tar.xz",
+    "hash": "sha256-v5fUr1/cEV5n5pom/RoFqZ96hN8qi30YRROFqro9fDk="
   },
   "kamoso": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kamoso-25.12.1.tar.xz",
-    "hash": "sha256-t8Vyz2df9OjuTsB7bBdtcvtoOBRsihYADbFIN0//lSY="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kamoso-25.12.2.tar.xz",
+    "hash": "sha256-o8gO3zFfz9DvSa0YCEECAvgIPKk184du66A2gcLAY6c="
   },
   "kanagram": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kanagram-25.12.1.tar.xz",
-    "hash": "sha256-dxbg+5FDbgXdMniQRKSuTRYyFn2zt4UPuzFpofAMEMc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kanagram-25.12.2.tar.xz",
+    "hash": "sha256-WyHR6evzQhQJYV62rxe4vr41Ug6sSjckCCCNOh+AKwU="
   },
   "kapman": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kapman-25.12.1.tar.xz",
-    "hash": "sha256-mAt2PNeIv5B9bHmCNkO2gDWGZCHc/jwQvqAbpuzGtvo="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kapman-25.12.2.tar.xz",
+    "hash": "sha256-vl8v870DPHAM+M7w4vcbRziZbE1TaoiqoO49f0/n2tw="
   },
   "kapptemplate": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kapptemplate-25.12.1.tar.xz",
-    "hash": "sha256-JFi6A+a2Mv/dP7aP33bplehMf3mDImSdmKZN9Wi/tGo="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kapptemplate-25.12.2.tar.xz",
+    "hash": "sha256-f1p5IuG65thFk0CfN+2SeMU3LqYYq9gitqWNRPMe1u4="
   },
   "kasts": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kasts-25.12.1.tar.xz",
-    "hash": "sha256-6LegJOETuQR5M8TlAvv7D1qBTiQ+qSMCwpq9ZiaWhmI="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kasts-25.12.2.tar.xz",
+    "hash": "sha256-N0qFqu3+M6O5vYgLD69UHaFafFI4xJES7jRClbP5PCE="
   },
   "kate": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kate-25.12.1.tar.xz",
-    "hash": "sha256-EyMBTKQFSsYk3VgFwRKLpmaoYa4sOiL7oecD30L5KEQ="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kate-25.12.2.tar.xz",
+    "hash": "sha256-CE19dccDJkOPSjT+yzV22ZaICGUMGFLERyZHL5JnBio="
   },
   "katomic": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/katomic-25.12.1.tar.xz",
-    "hash": "sha256-xHt+NXFoTNOe7cb1aw9AZXQSQlWlFnZ4U10vk9jsJKo="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/katomic-25.12.2.tar.xz",
+    "hash": "sha256-TxomswuXgF7P/VnJa8kAwxcVt7MWDlKu+wkpYyM5ooE="
   },
   "kbackup": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kbackup-25.12.1.tar.xz",
-    "hash": "sha256-rQrLYflyYLiPsrzWeodqOkK8h28/FBafoHvAy3Y+qgU="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kbackup-25.12.2.tar.xz",
+    "hash": "sha256-GZoaQJs3fBkDlYRvZY1HEeIwKUF+ej8CEq9zLBcKi80="
   },
   "kblackbox": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kblackbox-25.12.1.tar.xz",
-    "hash": "sha256-871/NBVeMKIM1uqI8p+lipmtv+2TsQZA3bfuUtEyo8c="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kblackbox-25.12.2.tar.xz",
+    "hash": "sha256-CSBE0YI5gsQeHQktRC3uAbjabPioV1KKcl7yNO8i7yE="
   },
   "kblocks": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kblocks-25.12.1.tar.xz",
-    "hash": "sha256-hbE7LDyQCp73GfeyqJNPwN8N/3hTv8auTkQYCkqkdPw="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kblocks-25.12.2.tar.xz",
+    "hash": "sha256-vEK19C3/bKnuuE3hYu9dxN8bzyxKJqUa+FGenAE1RAc="
   },
   "kbounce": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kbounce-25.12.1.tar.xz",
-    "hash": "sha256-NFCy2MGZ6H3BzmcyIkoxmg6U+VVaKgv+ZgzNsajnaO0="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kbounce-25.12.2.tar.xz",
+    "hash": "sha256-1dQza362LZSWpDGYP8Oc4rEufiEGb1/Hwoz9o0NNOyA="
   },
   "kbreakout": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kbreakout-25.12.1.tar.xz",
-    "hash": "sha256-uCFywt63/yvQV7Ux1d4zrKWVU18lzBhZWWTFxXEwDtk="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kbreakout-25.12.2.tar.xz",
+    "hash": "sha256-1dTHRsUFW7d9a6Y6VR6eWF2onn34VuQbHfkjeZBKycc="
   },
   "kbruch": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kbruch-25.12.1.tar.xz",
-    "hash": "sha256-eZIv0OUoKbuzWVnoGMmqIixyrcX4qOF8Vq4Brzh6FgU="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kbruch-25.12.2.tar.xz",
+    "hash": "sha256-hb84PToFLtjL6BWLpXAW2Pi8lWYNAVCLjuaKq4Kzn8k="
   },
   "kcachegrind": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kcachegrind-25.12.1.tar.xz",
-    "hash": "sha256-8pHN2tcS6E3rGSAqqGQdaVDP1SIo318zQbdr/Fdoc30="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kcachegrind-25.12.2.tar.xz",
+    "hash": "sha256-Rug3s60S+dvqaO7QQCGc5+ZqxYtH/ClDChpPk9dZGwc="
   },
   "kcalc": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kcalc-25.12.1.tar.xz",
-    "hash": "sha256-NJ9CNbFJX2CcSH+k9UnO5GmgWC3Lp7ez77zRyr3DlAU="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kcalc-25.12.2.tar.xz",
+    "hash": "sha256-qzY1WAI/rBfNfr4u4t53ThrnojkNHykafHMW7A3xoXQ="
   },
   "kcalutils": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kcalutils-25.12.1.tar.xz",
-    "hash": "sha256-WcIjEBHyoePnS05jxTSx4HKUrIQhDDcp9ahoJ6Ru9VE="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kcalutils-25.12.2.tar.xz",
+    "hash": "sha256-/qTqUKP86WfyataK/w+lg+1VLmL6BRLD1IkVl+p8vnE="
   },
   "kcharselect": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kcharselect-25.12.1.tar.xz",
-    "hash": "sha256-qHhqb3Ft3jeIW9nQMMGAv5lUJtIEIiUYYc728IWzYYc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kcharselect-25.12.2.tar.xz",
+    "hash": "sha256-rzx8lMnHn1faj6RIPoWgPw9ABYvo41hnoMwoByzLzsg="
   },
   "kclock": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kclock-25.12.1.tar.xz",
-    "hash": "sha256-4DZ9mgidJihExOkl3XobOQV+JYS3hvxkCmA+3y5yMzU="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kclock-25.12.2.tar.xz",
+    "hash": "sha256-c12mdnLHyG8gILPfxPXKuQUZ4ZPe3WTj6p/1Lvx5zI4="
   },
   "kcolorchooser": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kcolorchooser-25.12.1.tar.xz",
-    "hash": "sha256-RflYEPLSHFcZEoWSZFIeItd7pNhJPNR0AvIcKffgAb0="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kcolorchooser-25.12.2.tar.xz",
+    "hash": "sha256-8i4SQXfTZaKlrHDkk10fp8QsPey5tLwUvcaeG9g6tCE="
   },
   "kcron": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kcron-25.12.1.tar.xz",
-    "hash": "sha256-c9cjekQoNs/fG3hvSg9Jwg5ZOe9QJ1OSjxvrb6SeohI="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kcron-25.12.2.tar.xz",
+    "hash": "sha256-h6bHQtYGGWj7B3IzOlw9R6A9ZdrSO35SJIKcuoOjSfI="
   },
   "kde-dev-scripts": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kde-dev-scripts-25.12.1.tar.xz",
-    "hash": "sha256-hJ7TMTDCjHwf7/WvO7EKWkSCN6UUgac1jFoouaYur3Q="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kde-dev-scripts-25.12.2.tar.xz",
+    "hash": "sha256-ChFwrx0g0E3zAONgOQtKzoFWW2+eY99XN+L9VoOm7rk="
   },
   "kde-dev-utils": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kde-dev-utils-25.12.1.tar.xz",
-    "hash": "sha256-0id9y/2Ll6BppKXddM2xf9pg1BVScivTj3JLjf+z3fk="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kde-dev-utils-25.12.2.tar.xz",
+    "hash": "sha256-TQo7andHu6uTbUjHUVXqpdYllHi9hOJay8q2lFLsv2M="
   },
   "kde-inotify-survey": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kde-inotify-survey-25.12.1.tar.xz",
-    "hash": "sha256-RNx+gIY+ZUeSDp3nwLnSHSqbnos+s19ta+a79wjqaPE="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kde-inotify-survey-25.12.2.tar.xz",
+    "hash": "sha256-g4OVHo0SInXsPUenoqZVygcA+cqSuBibdDtOQumoDsc="
   },
   "kdebugsettings": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kdebugsettings-25.12.1.tar.xz",
-    "hash": "sha256-yKVxSd8BKkeWaRHgkfZV47HBwHXn8Ez0vNzvokDKEsk="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kdebugsettings-25.12.2.tar.xz",
+    "hash": "sha256-akh58pkuZ/681E2/wLdm3b8ib4yShiEJwqzIfqBP52k="
   },
   "kdeconnect-kde": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kdeconnect-kde-25.12.1.tar.xz",
-    "hash": "sha256-fWOFe34cJ6ANvbqyb6OE/H2Tv+MtgrlZQ6lE1He+Wtc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kdeconnect-kde-25.12.2.tar.xz",
+    "hash": "sha256-0FBLvDVy9+ExmDeG7ducWAmG5eRrtEuUpt93qHd+TvI="
   },
   "kdeedu-data": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kdeedu-data-25.12.1.tar.xz",
-    "hash": "sha256-6rspwNppkWGIglaYcxSnUQ0aIxKEBOpUtwoMkJiLYL8="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kdeedu-data-25.12.2.tar.xz",
+    "hash": "sha256-yeynRqeiaQUClV10NC/9oi7QTf7Wfq3qjwVzCILDt94="
   },
   "kdegraphics-mobipocket": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kdegraphics-mobipocket-25.12.1.tar.xz",
-    "hash": "sha256-Mn+uAT4GsmM2+tEpp0G2ufkxoTSPUXStPMJ5IHNd0uM="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kdegraphics-mobipocket-25.12.2.tar.xz",
+    "hash": "sha256-8PWqLsRCyMEiWpCqQaGbx1TKtIvu44AiG6SZM2eAOsQ="
   },
   "kdegraphics-thumbnailers": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kdegraphics-thumbnailers-25.12.1.tar.xz",
-    "hash": "sha256-OxgGGYWI7LjNJ//laZnVOEoZ7z7Gvg388E1nlH2q1/k="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kdegraphics-thumbnailers-25.12.2.tar.xz",
+    "hash": "sha256-H+q55a0aotirzt16M7U3ZEvxw/NCf/1qVci4M2j4btM="
   },
   "kdenetwork-filesharing": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kdenetwork-filesharing-25.12.1.tar.xz",
-    "hash": "sha256-QJxXAgMJ9/7hFnCFi513vcYCY8xdBEm19E+yfN8e+E0="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kdenetwork-filesharing-25.12.2.tar.xz",
+    "hash": "sha256-aaT3dF1IprDOoZxNmHFJ5OVDxGtuqhXT0Zx4V+TwrnA="
   },
   "kdenlive": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kdenlive-25.12.1.tar.xz",
-    "hash": "sha256-q0DaMYlqHgkx5qzVmCAILA4QzF78WZ1AAl/AoOuAOcA="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kdenlive-25.12.2.tar.xz",
+    "hash": "sha256-Wh8sFZc0py7Iv5MwgywlF1p/A3sbHRx7f6uWAlC/gVQ="
   },
   "kdepim-addons": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kdepim-addons-25.12.1.tar.xz",
-    "hash": "sha256-t2y4AbFROmbv+0mgFgwGlk1FJc/4iITBZq3lJ6s60Sc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kdepim-addons-25.12.2.tar.xz",
+    "hash": "sha256-L9F1DInPVNlKtO505wSAwtjCRaAUkmN6SAdA6EzCjQY="
   },
   "kdepim-runtime": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kdepim-runtime-25.12.1.tar.xz",
-    "hash": "sha256-HnJs57YBvqyH/sCkKnvkZjim09bZdN/Ow3qWfw/Nr/U="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kdepim-runtime-25.12.2.tar.xz",
+    "hash": "sha256-jcyV0LgIP1Vm1d7KAIBGRL5c8dRsR3KDjKTxL1pFYuU="
   },
   "kdesdk-kio": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kdesdk-kio-25.12.1.tar.xz",
-    "hash": "sha256-RIXNyn3jjFpQ8I082x/1YJUjNfztPMg3RFFWvnOzk6A="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kdesdk-kio-25.12.2.tar.xz",
+    "hash": "sha256-qmntgQyR6JddglanWFLeGl+XU42AmSyEyRUvIUIzQ30="
   },
   "kdesdk-thumbnailers": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kdesdk-thumbnailers-25.12.1.tar.xz",
-    "hash": "sha256-WYBidUSXEsMux8Uv+TukrLpAAZZHaFWWSVVRfOYPZLo="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kdesdk-thumbnailers-25.12.2.tar.xz",
+    "hash": "sha256-f/flgMoa687MLF75vy4VE1r43xYVZyxxM10MDsTMeZ0="
   },
   "kdev-php": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kdev-php-25.12.1.tar.xz",
-    "hash": "sha256-7+NHbVzvwGvpt3tP6IOV5LTcWJFBHIclXghWNgNFvgs="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kdev-php-25.12.2.tar.xz",
+    "hash": "sha256-pYxet14tBMfbp1Vx6Z5sKmM3idAijSFbYFGIeVhxbx4="
   },
   "kdev-python": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kdev-python-25.12.1.tar.xz",
-    "hash": "sha256-EdQZUhdGzl5ovlMCBqJaheXFxObdPIeTLB8JIbfaHPU="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kdev-python-25.12.2.tar.xz",
+    "hash": "sha256-y6oEM3tUi5QRRr5TiU2RxO+QpUvNW0lmQbn2aoyJhZs="
   },
   "kdevelop": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kdevelop-25.12.1.tar.xz",
-    "hash": "sha256-RsUcL7sqH3qAZlECBJalPFZbPZgrbUWhUcZm5TWyqK0="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kdevelop-25.12.2.tar.xz",
+    "hash": "sha256-ZGT/LycfOTrOS6faTyP770izWZmLEtlIb10Z5WQ3pmk="
   },
   "kdf": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kdf-25.12.1.tar.xz",
-    "hash": "sha256-bplWvC2fqoru8G+NDNpZKrNPHkEX/vpi8y7tKigtPiM="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kdf-25.12.2.tar.xz",
+    "hash": "sha256-O94n3gC9GIx9L3NI0NfmIo7NTc0QRJgWMJLSpz6EEvA="
   },
   "kdialog": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kdialog-25.12.1.tar.xz",
-    "hash": "sha256-EC1hNVMbh2LCwzeEQtHP+C89ZxgJcmLfF1AxIeCuKgI="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kdialog-25.12.2.tar.xz",
+    "hash": "sha256-HFLJ+ReEo17bGEWJ++A1DUjZPTgyD9tYtNvqgZuoAoQ="
   },
   "kdiamond": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kdiamond-25.12.1.tar.xz",
-    "hash": "sha256-cBgf7AD93dX9jGplwujFgc7qMuKaDMqSzKSfVWiwvOM="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kdiamond-25.12.2.tar.xz",
+    "hash": "sha256-4RkXBTyCIiZ2LcUUYtIzydMOrOOcTiuWBqMGPLmvR8I="
   },
   "keditbookmarks": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/keditbookmarks-25.12.1.tar.xz",
-    "hash": "sha256-srLSM6/5jLeb74lRHi4miP8HEaj17APKl/VEn8m9O7w="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/keditbookmarks-25.12.2.tar.xz",
+    "hash": "sha256-huM4R2jDfzKCiaMbv0y4+hlKWt/vq/tHULUXCpAtqBI="
   },
   "keysmith": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/keysmith-25.12.1.tar.xz",
-    "hash": "sha256-m0iYeDOYRtGnzdnXs03aT9iJJHjI02qSZ9y7fWjayBQ="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/keysmith-25.12.2.tar.xz",
+    "hash": "sha256-H0wDwIDWMtwwug7leeYTcG6Of9FQpI3SFx0Gp8GrGjc="
   },
   "kfind": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kfind-25.12.1.tar.xz",
-    "hash": "sha256-lg0leCWy/5kymCO+Wllkg2wug+QygN33lsj58WgfjPQ="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kfind-25.12.2.tar.xz",
+    "hash": "sha256-arRgf8LJ47PAT6SivmYHTWUVXC+/HEdxcGiIOZX7O6k="
   },
   "kfourinline": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kfourinline-25.12.1.tar.xz",
-    "hash": "sha256-0zmg+JvkNJpafYus2wAs+jEYW1nv7LUTjR3RZ96LkZE="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kfourinline-25.12.2.tar.xz",
+    "hash": "sha256-d/PCK6IC3cZlz2y+wiUJ57LBu68zISoI9qvVkVhzMCY="
   },
   "kgeography": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kgeography-25.12.1.tar.xz",
-    "hash": "sha256-1nZIIixKKPP2UcNdcX3T+8i9xCCvHhwxmNFAu3ZaOe0="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kgeography-25.12.2.tar.xz",
+    "hash": "sha256-O0XMzSQCECBm1+8WLMeqydfAYymMw/QZwN0x/vrbSQw="
   },
   "kget": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kget-25.12.1.tar.xz",
-    "hash": "sha256-0gX4X6co9+i42/kO1iGojNRhv69WKZhlsfJLOrNs88Y="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kget-25.12.2.tar.xz",
+    "hash": "sha256-AsOrdYOlgg/M0szZvf35n2vGUVKDhL/UErPA1G1+imA="
   },
   "kgoldrunner": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kgoldrunner-25.12.1.tar.xz",
-    "hash": "sha256-6xCus47JTA/w+6TuUGxiOqqIOBDZ+YGN+vq1myH7AQ0="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kgoldrunner-25.12.2.tar.xz",
+    "hash": "sha256-tRvWm/DK8MMYazh0F1rK1d8GZDR5i3cfFxguenJHC7w="
   },
   "kgpg": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kgpg-25.12.1.tar.xz",
-    "hash": "sha256-t3bvnloQoV4ZXzRrtBEfJh07/tOLaSHrNOnXdhSGLWY="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kgpg-25.12.2.tar.xz",
+    "hash": "sha256-dHDCMZP3sEiQ+Wc5rsfxdyxd38FyKtNqAh3gBqaIxtQ="
   },
   "kgraphviewer": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kgraphviewer-25.12.1.tar.xz",
-    "hash": "sha256-XHcLOW4oPiCqEnE0A4OkcwrfUKgbhJA8E60iPpq8LkE="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kgraphviewer-25.12.2.tar.xz",
+    "hash": "sha256-tJ85muqv5ZXVPICvIInhMT0QcAmZprTgDSwCKtr/roY="
   },
   "khangman": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/khangman-25.12.1.tar.xz",
-    "hash": "sha256-lxLcwWm1kkPSoyNAh6PI+lFQDGYGVEMOFsVlcWZ4u18="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/khangman-25.12.2.tar.xz",
+    "hash": "sha256-yyqyvm72niar/GLWzIn7+ooI1Ue0D/NFyIhbJjATt3E="
   },
   "khealthcertificate": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/khealthcertificate-25.12.1.tar.xz",
-    "hash": "sha256-oalvkOoSEKXqDwnlgKpwQ9lNfyY2p8G9QLLI7z+nbgY="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/khealthcertificate-25.12.2.tar.xz",
+    "hash": "sha256-XwZtE+YUIma3CGPHTtB2Fwk5a3OFhMkNBJ/nyzOLxV4="
   },
   "khelpcenter": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/khelpcenter-25.12.1.tar.xz",
-    "hash": "sha256-aaPNiwM7sRo1cVJy6TRJ/AdK/dqqjDYwpOLj9ilZHlA="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/khelpcenter-25.12.2.tar.xz",
+    "hash": "sha256-xBpUdzwhklFdRke90XACQmpLz2rHQFyCx5FwywTh2mw="
   },
   "kidentitymanagement": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kidentitymanagement-25.12.1.tar.xz",
-    "hash": "sha256-cLZqE8ZKM+U9NUg+ny9CKUCXkUvPV8iYTl8uve2gqjQ="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kidentitymanagement-25.12.2.tar.xz",
+    "hash": "sha256-MFzQGjYM5gOGyuXADWQ2iq8xWaT9pUhW3wcsLWwDzbA="
   },
   "kig": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kig-25.12.1.tar.xz",
-    "hash": "sha256-klk/X7/siQKYBfBDwjZk/eSDHR19YyPiVwfYDt0gPl0="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kig-25.12.2.tar.xz",
+    "hash": "sha256-zF1iJKa1BMTp3GMhstfd6b2JcAdSUjrq9mX4PVT0Dt0="
   },
   "kigo": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kigo-25.12.1.tar.xz",
-    "hash": "sha256-qCURKjezgWe7o/tPEkHsEt0MiRU2JxGg/Em8iDP3BJ4="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kigo-25.12.2.tar.xz",
+    "hash": "sha256-UJpLdGhJEePksyRgn+/pmlpByGYNthfDYAbPeh2D018="
   },
   "killbots": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/killbots-25.12.1.tar.xz",
-    "hash": "sha256-Z2AQgsv+x0+T7wqBstD4l6PFIdzyRXMJO9/af4LE9I4="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/killbots-25.12.2.tar.xz",
+    "hash": "sha256-IQYJH8grwuC4jLuHUTdDZYj1mdLDfvY5lZ1xOlMQZtg="
   },
   "kimagemapeditor": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kimagemapeditor-25.12.1.tar.xz",
-    "hash": "sha256-X9F5fDge8bbtEqQEkxbvvSb/ygLWK6zmaM76gyjvnEE="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kimagemapeditor-25.12.2.tar.xz",
+    "hash": "sha256-6xCnLeQLBM0A96t8dSWxK+3i275IXwoso+wzlXBllk8="
   },
   "kimap": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kimap-25.12.1.tar.xz",
-    "hash": "sha256-tGbyiOg3EUlPM56AbymviAHbPxOj5KPfqJ8R2fKmN3I="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kimap-25.12.2.tar.xz",
+    "hash": "sha256-Hlehg1AWeMERsCdKcL9CVV97I+HVmJox9CRUPwFuR4s="
   },
   "kio-admin": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kio-admin-25.12.1.tar.xz",
-    "hash": "sha256-qWwOJWQgXECuEnMyMEEEgK2UKdqmSzsK5c27jRuViDk="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kio-admin-25.12.2.tar.xz",
+    "hash": "sha256-7tAlcEYfIxRaoUUKzubQKBIjwicXO8lVQfXsYYt/m0Y="
   },
   "kio-extras": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kio-extras-25.12.1.tar.xz",
-    "hash": "sha256-30ZOPPnug9cvU0bjeUG+0F7qHQ5fSd/YHJQK6uw2nVc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kio-extras-25.12.2.tar.xz",
+    "hash": "sha256-cm/B602JFzTr7tWCAQ3QoGQj/OpSdfHgbjGCoDAFayo="
   },
   "kio-gdrive": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kio-gdrive-25.12.1.tar.xz",
-    "hash": "sha256-LV9uVxi0czgKvnQKepubbrtDl7iKbFKf4WMsnig2oYI="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kio-gdrive-25.12.2.tar.xz",
+    "hash": "sha256-Om3p+wLZSPV/j8UQmthUFW/iYWTmxyuNkSzVumRlrRU="
   },
   "kio-zeroconf": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kio-zeroconf-25.12.1.tar.xz",
-    "hash": "sha256-c+OhDsfdNEdRhgIOafkGp4OO4XjsWHRrlGZ0R7iLHas="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kio-zeroconf-25.12.2.tar.xz",
+    "hash": "sha256-uyy8EajGxWMnXrVho4CTFf2mVoDQjihYQ/1l2An9UBc="
   },
   "kirigami-gallery": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kirigami-gallery-25.12.1.tar.xz",
-    "hash": "sha256-32UfDVZZm+zBuKkFGBTFCQaKXolvEaoXCvWu07+K1po="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kirigami-gallery-25.12.2.tar.xz",
+    "hash": "sha256-AG0YpvlzZ8FMEcNvw03XxB+dYdEQ5HpzZ+jA/+hapOc="
   },
   "kiriki": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kiriki-25.12.1.tar.xz",
-    "hash": "sha256-b7IpdTHxiejJIYaShHtFD9LlAOpSCIOTGeFVWXls4Nc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kiriki-25.12.2.tar.xz",
+    "hash": "sha256-Jj5TyFjcU9+VcPZrNQaHTeyEU8hClWRz8H1TKiqRQoQ="
   },
   "kiten": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kiten-25.12.1.tar.xz",
-    "hash": "sha256-DvYG8i/Eb6/r0sITGqQI3QYopj7ChRhJUAhO2VXDCdc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kiten-25.12.2.tar.xz",
+    "hash": "sha256-fvgyepn35wb1UePmi/TMnaNuVxWvJw5OiVfkYcFCGrA="
   },
   "kitinerary": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kitinerary-25.12.1.tar.xz",
-    "hash": "sha256-oup7bItMo/sG4mwUuq4sI4fEDk00qTg8FYsctIylzao="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kitinerary-25.12.2.tar.xz",
+    "hash": "sha256-b1B0/41P0GQKfQ836cFLO7AxbxIWJcfVBRPacG1DkEY="
   },
   "kjournald": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kjournald-25.12.1.tar.xz",
-    "hash": "sha256-1DlcsblscuCrbRIP4fjVU6o0bp1DBui0FNKOopG7Jqg="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kjournald-25.12.2.tar.xz",
+    "hash": "sha256-k3dDIkDG6JzBTrmI13EZsaMAKwAWxlQS2YCH0VeS2wM="
   },
   "kjumpingcube": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kjumpingcube-25.12.1.tar.xz",
-    "hash": "sha256-9bdi2n6cim3zv29rBEwZuqtxvc9K0lqM7mCmOwIhe38="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kjumpingcube-25.12.2.tar.xz",
+    "hash": "sha256-QInqNNqDpppIDF1nZMhYmATdmbjWFV74DIZX//YBPV4="
   },
   "kldap": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kldap-25.12.1.tar.xz",
-    "hash": "sha256-Bkwvkoc8qoYBdXeMrh5SRkAiwt51xj2mvJKrbaIDkbM="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kldap-25.12.2.tar.xz",
+    "hash": "sha256-yhPQ7J4ctNGdZUufVSUf9bNvzGScqzrdjEbM4Xh/qAo="
   },
   "kleopatra": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kleopatra-25.12.1.tar.xz",
-    "hash": "sha256-HD06Ny3meIAKgzR5nluM2huWvvidO9Dv6zIaElBAO9c="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kleopatra-25.12.2.tar.xz",
+    "hash": "sha256-ub7Yn+QAtHzCUJAOMLLEgBpgy18Z0ZvoLeOg8Jz2X5M="
   },
   "klettres": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/klettres-25.12.1.tar.xz",
-    "hash": "sha256-Lf78xFSyrBmUCsUMLGvDhU0GFT7S97OJpru7F66pn24="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/klettres-25.12.2.tar.xz",
+    "hash": "sha256-g1QlB1M5SGeTz+T46yEIMNPZV0KeQdixwg8KLvFrbno="
   },
   "klickety": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/klickety-25.12.1.tar.xz",
-    "hash": "sha256-OHFoOykUtWEqKpLT4kp2lDnR8u/s1yVeLJy7WLBllMw="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/klickety-25.12.2.tar.xz",
+    "hash": "sha256-cZ75UY7UmuJGENn3D4uqp2/47vzXrvYpF0/vut9S2IU="
   },
   "klines": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/klines-25.12.1.tar.xz",
-    "hash": "sha256-yaZkgOPTXi2/KlQ43wb/oblcb8WVG+ivU6aYBeGxRuU="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/klines-25.12.2.tar.xz",
+    "hash": "sha256-/9UZarywZlEzuNB8qC1pxjAP+BXat1ZKzn33alU+gQM="
   },
   "kmag": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kmag-25.12.1.tar.xz",
-    "hash": "sha256-PlHw+xc0Fhp/97cPAuoAxD89o393iyY69JXwVpAYggQ="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kmag-25.12.2.tar.xz",
+    "hash": "sha256-BjuiQECdpvP/cm3IWcxGofoACLhwOnUPmNAXY++4jPA="
   },
   "kmahjongg": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kmahjongg-25.12.1.tar.xz",
-    "hash": "sha256-v92ntK/8ipANMt7+Olue0+jLYq/5VyYLrOB3YCkSrKE="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kmahjongg-25.12.2.tar.xz",
+    "hash": "sha256-zZ/Uix7+fCFGiOyrHV3s7tle+QqdoZOMdffZgyo9FPE="
   },
   "kmail": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kmail-25.12.1.tar.xz",
-    "hash": "sha256-f/JfI1qSEGnMXBHuNo1JA2TxO6lNHeKxsqVYT0oPTo8="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kmail-25.12.2.tar.xz",
+    "hash": "sha256-4Srj0/P+pxeo4bbxWF3lSn3d5t9cLdg1phKJIelNW3Q="
   },
   "kmail-account-wizard": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kmail-account-wizard-25.12.1.tar.xz",
-    "hash": "sha256-Tsb0Z5OFCG+3QSE2ryXkr7SWHiL0RCP5MxrkyeVOnOc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kmail-account-wizard-25.12.2.tar.xz",
+    "hash": "sha256-06Jb1aNhj5Lr+LzzZmOZz7n3FdZyQmUAD0Y4GN0Kma0="
   },
   "kmailtransport": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kmailtransport-25.12.1.tar.xz",
-    "hash": "sha256-iU5TeQv6JcLeBEok9Q9lMmAvANGvMUbFEwRnWu63NjA="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kmailtransport-25.12.2.tar.xz",
+    "hash": "sha256-+FQ3kBIAmvdLu5XXai+QPN27plSixjU1lTu6nhps6rw="
   },
   "kmbox": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kmbox-25.12.1.tar.xz",
-    "hash": "sha256-CxmBQ3JzpL7YD9garXMu7HpOpBABrWz4PPOJa20VLxw="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kmbox-25.12.2.tar.xz",
+    "hash": "sha256-wXXUzz7OjP2GpnafSDWdxVNjlzoi0M5cDrr03lM84y4="
   },
   "kmime": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kmime-25.12.1.tar.xz",
-    "hash": "sha256-yHUo/Wec0nxkuz/ws09PfTUY4/w8npdArQGhR/4DxHk="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kmime-25.12.2.tar.xz",
+    "hash": "sha256-jYEWettnVY5wf3xx9xDV8LGonWtUMBpKxRUY0YQbr2I="
   },
   "kmines": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kmines-25.12.1.tar.xz",
-    "hash": "sha256-/6e8GFFaCZVte+j5OIY/QkyrRvGWgW7oCFaff+mNqM8="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kmines-25.12.2.tar.xz",
+    "hash": "sha256-8SsH3ISdHJDUNpuaCY66LaCU8Rr3BZzp61SgQCHFkag="
   },
   "kmix": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kmix-25.12.1.tar.xz",
-    "hash": "sha256-m8NcJagZHOqrRBSoCjjFeQQVNoUo/3moJhXX9b2TjGo="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kmix-25.12.2.tar.xz",
+    "hash": "sha256-xwEusx6xm8TIqeNEQTpKTC7Dch/csWyKQDC5dxqw2S8="
   },
   "kmousetool": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kmousetool-25.12.1.tar.xz",
-    "hash": "sha256-z8csHyZKr5dJxJHpfOqxjyMZw7Pg35BOR/eY8rW/PX8="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kmousetool-25.12.2.tar.xz",
+    "hash": "sha256-U53DGVzmV00dhWM8CAeO5dbA1waZSJPQZmXppq1fcTo="
   },
   "kmouth": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kmouth-25.12.1.tar.xz",
-    "hash": "sha256-PE9Z//MTT8x2XfR8N40UEjBnNs8GoXiX2j3WyaGqbaQ="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kmouth-25.12.2.tar.xz",
+    "hash": "sha256-WzMqJcpv+72jrmH18GTCBpG1MFwDbY9xHWLDeApGn8I="
   },
   "kmplot": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kmplot-25.12.1.tar.xz",
-    "hash": "sha256-3aTZXrGH3SIfvA8Hi8Yr1o2lFT4w6wvXB/Grbv6Emzo="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kmplot-25.12.2.tar.xz",
+    "hash": "sha256-USja7+ghW8KF12Mu+5TuzedjtgRUXFoHkxUjW6Pl6j8="
   },
   "knavalbattle": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/knavalbattle-25.12.1.tar.xz",
-    "hash": "sha256-0LBEQA6uOokxWuVdpXWcBwy4xPac39UsJrsFf5/Qubg="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/knavalbattle-25.12.2.tar.xz",
+    "hash": "sha256-JFj5Y8ge8P49LjbCfQ/gO9SRauWROWAvGU+ikHoz6rM="
   },
   "knetwalk": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/knetwalk-25.12.1.tar.xz",
-    "hash": "sha256-fpHv/EtzNOoZHsOiklGNMKcJh7RPz2ioLuHJBPBrIaI="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/knetwalk-25.12.2.tar.xz",
+    "hash": "sha256-Vc+sV1Poub2Ga7YR54FAXxe5wXWRiobazORGwbphuvo="
   },
   "knights": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/knights-25.12.1.tar.xz",
-    "hash": "sha256-lGYazOIMIugjm1Z7tFIqbJ7zZ9CAYHc7+yRs8bnnJlc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/knights-25.12.2.tar.xz",
+    "hash": "sha256-d5Ll7Kgm6PtiKaYiktG2CQKMXTvGEOIQVQDX/th7dG8="
   },
   "koko": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/koko-25.12.1.tar.xz",
-    "hash": "sha256-DB58+9WPD15GfxKMiRpflTF2yJmRjVd3G4O1X3Tf9bs="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/koko-25.12.2.tar.xz",
+    "hash": "sha256-zyCldwrbwnEU55X6DF5PeCCYq4LNCXOCSGw57cUJJ+A="
   },
   "kolf": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kolf-25.12.1.tar.xz",
-    "hash": "sha256-rBzbGoBKOZJBU/01wcjyO4tmf/vXltZ81PjCR0NdpOM="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kolf-25.12.2.tar.xz",
+    "hash": "sha256-4+mwgH/TFgc4ldUlQHwX8c1iSxUl9kJSPjBsJyaACUI="
   },
   "kollision": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kollision-25.12.1.tar.xz",
-    "hash": "sha256-wZwOg3P35rbkqIF8Yf1KUgTec4C4NUmabTTXpbZ77y8="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kollision-25.12.2.tar.xz",
+    "hash": "sha256-IyUUFt9XXYz9XjP/hjux48yqsaloqQVPo10tBFh5hhI="
   },
   "kolourpaint": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kolourpaint-25.12.1.tar.xz",
-    "hash": "sha256-EfO4UKu10ThziEMrPgJSF1HqlpATEjEPTgsislUPf0Q="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kolourpaint-25.12.2.tar.xz",
+    "hash": "sha256-UmtjCvd5enn97A66eUgjbtKXXi06ZvU6ks+meH1az4Y="
   },
   "kompare": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kompare-25.12.1.tar.xz",
-    "hash": "sha256-3+2933xJvDwnhm7XF+FeiC/9RXsXyH7QzRL76zzb1FE="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kompare-25.12.2.tar.xz",
+    "hash": "sha256-ryLhedXFlbZu0yvppJ5GVv7rWvhfJqOogqg50RH7y4k="
   },
   "kongress": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kongress-25.12.1.tar.xz",
-    "hash": "sha256-fOR8ZbF5IskSTEpe5C5cNqUUSJhDI/1N19Hzk2B2rNk="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kongress-25.12.2.tar.xz",
+    "hash": "sha256-ZE2fRZh6mhQShqfQ6/RkDRlYEfB+Ssj7Oys5OFgQwDY="
   },
   "konqueror": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/konqueror-25.12.1.tar.xz",
-    "hash": "sha256-e32pBn5TnOlZ2gsMyNOiMf2EM2+GyiT3ks/E87wix8s="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/konqueror-25.12.2.tar.xz",
+    "hash": "sha256-6M5/u+qy6Y7ZhFYzxMEw0AuRmgdYg6fZj/t7XNQqNZY="
   },
   "konquest": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/konquest-25.12.1.tar.xz",
-    "hash": "sha256-mncLgUtLzEZ6+lHGm00khHXhJbTmXMAmZhFpKiXibDM="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/konquest-25.12.2.tar.xz",
+    "hash": "sha256-84NiHsBjkx2bGfyFowtDOSkmFRA9xzxgp3Q42VMqWCk="
   },
   "konsole": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/konsole-25.12.1.tar.xz",
-    "hash": "sha256-gIxBjZok3QJJ/6xuqMfz1LxtLeEIfRcGK9mxXGDjVtk="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/konsole-25.12.2.tar.xz",
+    "hash": "sha256-giAGmEQFG1hMVTt+faTDwexm+aefLzhrqhqbkUNvUEY="
   },
   "kontact": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kontact-25.12.1.tar.xz",
-    "hash": "sha256-ThB3w2OXuJ0WEKWoIykSbGqyQb0fL569iqNBtK/rEmM="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kontact-25.12.2.tar.xz",
+    "hash": "sha256-GAQL5uGsU+dB5ej+5LCMVzgOCI4WYf1oODO3+xpNM1E="
   },
   "kontactinterface": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kontactinterface-25.12.1.tar.xz",
-    "hash": "sha256-Q1hcn2ofED0H1es6+jU8rp7+g+dKgI2s7/F9ST2CJAM="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kontactinterface-25.12.2.tar.xz",
+    "hash": "sha256-aHMabTqCyF04IOuK+Uyd2E9asCgXZ61/NQYzb9Qu9GM="
   },
   "kontrast": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kontrast-25.12.1.tar.xz",
-    "hash": "sha256-vbRH3cbdm7mJqB61tDa7NkGC+OsAwGAcSqK3lwUnolM="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kontrast-25.12.2.tar.xz",
+    "hash": "sha256-UScdyOo7/n9UzVJisK4cTypFi1kG8G9A9pkfdO944Tc="
   },
   "konversation": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/konversation-25.12.1.tar.xz",
-    "hash": "sha256-hm+AKBBXnxhdQsobgGVWHnGK4hUH7kbzskAtdlV57ZE="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/konversation-25.12.2.tar.xz",
+    "hash": "sha256-/n+OTkvi6A0fNnxDOesieFLmn1M9LUFF2dIAXA1wIfI="
   },
   "kopeninghours": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kopeninghours-25.12.1.tar.xz",
-    "hash": "sha256-ZB/9G/1XAuR/OShnR/cvMNEWveJTVr3b0awfsYbViq8="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kopeninghours-25.12.2.tar.xz",
+    "hash": "sha256-zQEX0LqkzfZsXHTUMYtux3fKNgijc1myUeQCt7UML+o="
   },
   "korganizer": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/korganizer-25.12.1.tar.xz",
-    "hash": "sha256-QEeInLYtedmo8gYX3qyX45NWDGNGocWIu8o0Jpx3ZWc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/korganizer-25.12.2.tar.xz",
+    "hash": "sha256-sEuAyCgDKBtTXbkBprBPSfPTNRnjhNmsVoYI1xVAOOU="
   },
   "kosmindoormap": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kosmindoormap-25.12.1.tar.xz",
-    "hash": "sha256-mP+T1AvFGQpb3MzCq4Na9X7rpig+9nPXlfxo2Cm+d/s="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kosmindoormap-25.12.2.tar.xz",
+    "hash": "sha256-GIXD/e35DQ3VVBGwKJCW5HrW8qlcOH7oewFG1rztu3c="
   },
   "kpat": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kpat-25.12.1.tar.xz",
-    "hash": "sha256-ewa7gLavcc28eaQbg8aWmDLiRXZV84hjxhKNtqvp6ZQ="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kpat-25.12.2.tar.xz",
+    "hash": "sha256-ZAqVPSJjmwgFR6Ue4C59N6nQHHOBwt130gURkJRhKVM="
   },
   "kpimtextedit": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kpimtextedit-25.12.1.tar.xz",
-    "hash": "sha256-DnsOYUsxTkkQRyd/ECmQsre4tZWc+ca4PIcpZv9Zn8Q="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kpimtextedit-25.12.2.tar.xz",
+    "hash": "sha256-fv7TuSMi8u19qAwV7sa4OGYtjEyeTdbJCb/M8WCaHlQ="
   },
   "kpkpass": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kpkpass-25.12.1.tar.xz",
-    "hash": "sha256-ROhxaEk5KrO7srrIEtar67ODhDmCwHDyUg402eg1TZc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kpkpass-25.12.2.tar.xz",
+    "hash": "sha256-8ElREr4aYYMfrRanXDNm+LKF32DCkzoFpBSQHIHRjB0="
   },
   "kpmcore": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kpmcore-25.12.1.tar.xz",
-    "hash": "sha256-GNHUbRyGbtkxKPWO6YUMmTvAqzdcwnyhzU7CDY/Nxis="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kpmcore-25.12.2.tar.xz",
+    "hash": "sha256-MiD+SzCVst9tI4H4rfPdL1CvCF6/O9+N7pf3w9t7STM="
   },
   "kpublictransport": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kpublictransport-25.12.1.tar.xz",
-    "hash": "sha256-pGDue6CZfTzo3uK30fROntNdNSFMjcCj2TOull9fNkg="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kpublictransport-25.12.2.tar.xz",
+    "hash": "sha256-FDgonUI89wBZyOcpOdilGgwFTwRuKL8woGCVnT3e9Ds="
   },
   "kqtquickcharts": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kqtquickcharts-25.12.1.tar.xz",
-    "hash": "sha256-+z2/ph412FcyWaCN5nfMFNvb1M59jl1kQcJ+lcqt108="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kqtquickcharts-25.12.2.tar.xz",
+    "hash": "sha256-vHpYaMlzCRR8/6ZlYGBDr492xxtAAERvQdf17VwQRHw="
   },
   "krdc": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/krdc-25.12.1.tar.xz",
-    "hash": "sha256-U0fhHK8Kdm7RLRJpe3DVMxqRFclLvjMAyOrCgFRzf+4="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/krdc-25.12.2.tar.xz",
+    "hash": "sha256-UiWW+OZ4inIFbmYnCItKPfHFhuWcmKQaO35G98BkTBk="
   },
   "krecorder": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/krecorder-25.12.1.tar.xz",
-    "hash": "sha256-49humPe4XU6sq+sK3Ne2fVk12vxZC4jRaYamcIKys+U="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/krecorder-25.12.2.tar.xz",
+    "hash": "sha256-9Xm5+fZhFXxFBZBWiYupCNKXAyoE4pWFFYZOZ4VcX10="
   },
   "kreversi": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kreversi-25.12.1.tar.xz",
-    "hash": "sha256-Knn7wc6CTaPYdmbgUb6y8ECXfw7yWah+8bdlwrntsl4="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kreversi-25.12.2.tar.xz",
+    "hash": "sha256-mt/JU6hY85uTNbHgCvTCEU5uZCIhKkDRahgTFoosgHQ="
   },
   "krfb": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/krfb-25.12.1.tar.xz",
-    "hash": "sha256-5qQxYf2p8KXPGnUPu5CGYEmqGYqeDDmHrd7VQAnyiWk="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/krfb-25.12.2.tar.xz",
+    "hash": "sha256-vMhtM2Z/ZF8x4cJcZg2mER6Krg9QUnueGwxAoEMBcCU="
   },
   "kruler": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kruler-25.12.1.tar.xz",
-    "hash": "sha256-vHBUjPyBvvwwRVpqIpdzQ1qIYLDkHC3Dh6lRSF+zYYE="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kruler-25.12.2.tar.xz",
+    "hash": "sha256-DAcufWh0Xnt6xj30advfXrYjoYal2+Vm65mQfx5ptjw="
   },
   "ksanecore": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/ksanecore-25.12.1.tar.xz",
-    "hash": "sha256-X4bhpvNpcOOwqQ4WPxd0a4PgDa9Llno0Loc5RzMdNP4="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/ksanecore-25.12.2.tar.xz",
+    "hash": "sha256-hHzAFRG8KJhngeNsZvdfV+zX420vpCt7gLdN/g7eugk="
   },
   "kshisen": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kshisen-25.12.1.tar.xz",
-    "hash": "sha256-Z84LDB4HRygZkgPc3AEDgIM6UriVfMMdcJe3fj1gbIQ="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kshisen-25.12.2.tar.xz",
+    "hash": "sha256-Oz4hmr/zRGVpRbln95j5oFmKiOv8RVcCu45+qnkV140="
   },
   "ksirk": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/ksirk-25.12.1.tar.xz",
-    "hash": "sha256-p7qJ7Or2XolpACC+fJT1ZIfZLs/M6tDvAMrgtTNZD7E="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/ksirk-25.12.2.tar.xz",
+    "hash": "sha256-hs/4qQzYJvBSGyc5o/IhWOGnNl9frens4py6Busf5dM="
   },
   "ksmtp": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/ksmtp-25.12.1.tar.xz",
-    "hash": "sha256-P6XePH/YX5tKmaBGt0qZ/QiyCDkEz7sxmVwCkrkogOA="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/ksmtp-25.12.2.tar.xz",
+    "hash": "sha256-MxwjcQnWPDChYpOEHN+tJjoL3Mtg92eDEHim/+ZInkE="
   },
   "ksnakeduel": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/ksnakeduel-25.12.1.tar.xz",
-    "hash": "sha256-KZ/XRRg3G6nzDkHTcgF8Vl4wOjf9jCPuZjQ8SvUsMCg="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/ksnakeduel-25.12.2.tar.xz",
+    "hash": "sha256-/zo+ueSieHQif3acnSK6Z6uSXi429LQrJ9rSAB5oOLA="
   },
   "kspaceduel": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kspaceduel-25.12.1.tar.xz",
-    "hash": "sha256-dWZUzIYY0SCcmroWGJcjtlf4AR+99iDsDpW6rFnaXjg="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kspaceduel-25.12.2.tar.xz",
+    "hash": "sha256-t0fvueYHbKYCSNPUziMCNl54cE2Ci6pb8SEE6MRKIws="
   },
   "ksquares": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/ksquares-25.12.1.tar.xz",
-    "hash": "sha256-5ykfIRF3f07Y7iOpcVHKEiKO2QmdRuTc/CUmRmEF3M4="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/ksquares-25.12.2.tar.xz",
+    "hash": "sha256-g6vIYe5cKTwvr+E6wGeOZV5zHGeVpW9YRL0nILFZ0Q8="
   },
   "ksudoku": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/ksudoku-25.12.1.tar.xz",
-    "hash": "sha256-Hb10WUe/eoKJL2SKctSmy0IYTdaLj+XMWbOdta77m/c="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/ksudoku-25.12.2.tar.xz",
+    "hash": "sha256-+z5NdVDOXndJwDHmdYX/Xg8n9JfuNYRX2uOPbpc/Tuc="
   },
   "ksystemlog": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/ksystemlog-25.12.1.tar.xz",
-    "hash": "sha256-L1KsycT11KWLych/NFyZUenPMRcodbzkllGhLWG7Yf0="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/ksystemlog-25.12.2.tar.xz",
+    "hash": "sha256-K41VW9pdqV6j5mWv9l2cSu6W7fwQUHf7XnWLTOhQbNc="
   },
   "kteatime": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kteatime-25.12.1.tar.xz",
-    "hash": "sha256-//kDL6ABuZvyZG6RnX/COF48ripxKRj0cfZB13to3H4="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kteatime-25.12.2.tar.xz",
+    "hash": "sha256-slwyVjYzsKEf3YM9IQXCtqPtEcIwgu2ERsLvHhMGIc0="
   },
   "ktimer": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/ktimer-25.12.1.tar.xz",
-    "hash": "sha256-tUwEuewXqCpPDgzMfawktmhGKi7yKTgOyXBN4ZsXses="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/ktimer-25.12.2.tar.xz",
+    "hash": "sha256-YdCnGubkKQphG1YJv5bEhpd8P3kk+2E3M46aVwSaU0E="
   },
   "ktnef": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/ktnef-25.12.1.tar.xz",
-    "hash": "sha256-ihbRA+Cj1BOTRFBzGcsi0xu3sfBHHdc5QnGLLOBFylU="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/ktnef-25.12.2.tar.xz",
+    "hash": "sha256-pubs8xoMqSTjBBpAkdFEshX+J/MfivV6y6r6x4MU4Ts="
   },
   "ktorrent": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/ktorrent-25.12.1.tar.xz",
-    "hash": "sha256-mTaocMTYxDVniWEKcE1dHPLlhObB1jdv9XDcvuOCsFA="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/ktorrent-25.12.2.tar.xz",
+    "hash": "sha256-O1NKWPrLGiWahydaqOwxKVfNiG/8wj/UrAjgIuh8Ua4="
   },
   "ktouch": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/ktouch-25.12.1.tar.xz",
-    "hash": "sha256-W1su4RzTkDMwLPxH7qCG+IFFF5Go4/qKVTidc6HG6Uo="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/ktouch-25.12.2.tar.xz",
+    "hash": "sha256-nqXktJDzqF/QVCzEPCd6HuAyPxYWuN3f9RR/tNuZXEU="
   },
   "ktrip": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/ktrip-25.12.1.tar.xz",
-    "hash": "sha256-cNTIy/0S21qKLnln+wU1nYCXIcXvOgbDbQ575XpGulg="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/ktrip-25.12.2.tar.xz",
+    "hash": "sha256-r4wC8JSGXi55SQsrMVGIZh8ODoxkE6iilUUvem6TgNA="
   },
   "ktuberling": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/ktuberling-25.12.1.tar.xz",
-    "hash": "sha256-ZBq3/ozDXa3PpyMAcDyOQdy5ka9npvEEuoSIeTXKgkQ="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/ktuberling-25.12.2.tar.xz",
+    "hash": "sha256-5Hzo8QwSEXzqKL9PapKWLfjvlxUxD5DCUNOW3uX5Uik="
   },
   "kturtle": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kturtle-25.12.1.tar.xz",
-    "hash": "sha256-pz+It4x/LKkPw7V4eGqB2z+JUdurrXpVph7eIxQbNG4="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kturtle-25.12.2.tar.xz",
+    "hash": "sha256-3lAYxxmxnAKjXhwqSI5mc7u7PWOs9dl9wGmQU0SnKDc="
   },
   "kubrick": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kubrick-25.12.1.tar.xz",
-    "hash": "sha256-KjXenan6crlYlB3fPpKqBkugJ2KHnz0HOKVY/3tXDQQ="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kubrick-25.12.2.tar.xz",
+    "hash": "sha256-GEPliDWdeOpVj+SwYgH9SDnkvH3WE7js02fhawtj8ms="
   },
   "kunifiedpush": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kunifiedpush-25.12.1.tar.xz",
-    "hash": "sha256-aN55TjwSB0ajaXVE95A5qDUjAveURRPJkbjjIGNlYIc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kunifiedpush-25.12.2.tar.xz",
+    "hash": "sha256-4RHdU8ene/wy81g3W5ZJ7UGNnFrNnES5XsWgfJwgeLk="
   },
   "kwalletmanager": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kwalletmanager-25.12.1.tar.xz",
-    "hash": "sha256-P6aZx0Mp+DMD9wbD2NDh3Wf4cYM2fWqASyqPDt2BNro="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kwalletmanager-25.12.2.tar.xz",
+    "hash": "sha256-1KlmboRzK4dvKs1BuR9BWQxbCH+vEpDgC/FTvSMgcVE="
   },
   "kwave": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kwave-25.12.1.tar.xz",
-    "hash": "sha256-0O0NNjZJQzm+ay6fSkbWYaYXy0EDKY8i6xO/NySZLXI="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kwave-25.12.2.tar.xz",
+    "hash": "sha256-/mcF2q8hTBCfGRtFBQ2GMfMR5EL6mSb3ub9azgvb9LA="
   },
   "kweather": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kweather-25.12.1.tar.xz",
-    "hash": "sha256-HAOXaSkGGZbVTaxTRtB3SswoVicXPhDgqAxqeO1S5pc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kweather-25.12.2.tar.xz",
+    "hash": "sha256-2v7ccWlq1Ca0B3DFHt36luRQfrhORfSSAp9V+OVnLn8="
   },
   "kweathercore": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kweathercore-25.12.1.tar.xz",
-    "hash": "sha256-BxxWejP018GEmrA892LSleofiyJ1UDapFXFa0BNQiQc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kweathercore-25.12.2.tar.xz",
+    "hash": "sha256-VquZjbsEHQcfip30I3zH5dHm5XvJpzRBRHtpD578kRM="
   },
   "kwordquiz": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/kwordquiz-25.12.1.tar.xz",
-    "hash": "sha256-NqK54I3YXYAZaKu9Dq4oan7AsJT2xQG1iXfknaMRZxI="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/kwordquiz-25.12.2.tar.xz",
+    "hash": "sha256-4npaogSbw3xtn1oBHZQD6fIVHz7mEENqwu8/Hb8fK8M="
   },
   "libgravatar": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/libgravatar-25.12.1.tar.xz",
-    "hash": "sha256-7r0Kx66kirX1H0iJ+315NM+K9UX42IYe01njSx3wmtI="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/libgravatar-25.12.2.tar.xz",
+    "hash": "sha256-CG86MmlUQrSaJxbao1R1JjDirAVfmBCYikI75Rul0Dc="
   },
   "libkcddb": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/libkcddb-25.12.1.tar.xz",
-    "hash": "sha256-YJsCnKEQQtVG+KgUQGu+hX94EYJLoiGUjietELcmpFE="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/libkcddb-25.12.2.tar.xz",
+    "hash": "sha256-YsKBXU79NpWpWT1TU+Xbru78bFJnsWWuy1giBHC6IRA="
   },
   "libkcompactdisc": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/libkcompactdisc-25.12.1.tar.xz",
-    "hash": "sha256-TwtAmi+zMuapSlkEZffBeCiD0u12B4ElxzSxzAfxM8w="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/libkcompactdisc-25.12.2.tar.xz",
+    "hash": "sha256-AuW7UzCi3Z+64Nuh4chTanjcH4i6J1bouW+SgVbTwYA="
   },
   "libkdcraw": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/libkdcraw-25.12.1.tar.xz",
-    "hash": "sha256-/Ep0YSZah2aAERtr4dkUfrYpcelzcHj3V8DmmSx8SFc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/libkdcraw-25.12.2.tar.xz",
+    "hash": "sha256-8vb81h2PDwzCVvexY7vJmGr1VZ8BDkPcvAqD684kN5c="
   },
   "libkdegames": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/libkdegames-25.12.1.tar.xz",
-    "hash": "sha256-aSkMojzvhTdH/6W3Z6oF/AOX6MMUZKJYKDkKFusKgoc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/libkdegames-25.12.2.tar.xz",
+    "hash": "sha256-sliTO1KYeu/YEz7c3qNzp/ffKYMISmQtd2OiCGL9jHI="
   },
   "libkdepim": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/libkdepim-25.12.1.tar.xz",
-    "hash": "sha256-b825Vw3MMHbjay8rNrrGvwQEvQ1QCp7EGA/i7xdGGQQ="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/libkdepim-25.12.2.tar.xz",
+    "hash": "sha256-euX0JXCRTyF+Lgc6hluDld2IgY/Ojg5s0Bt1txRU248="
   },
   "libkeduvocdocument": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/libkeduvocdocument-25.12.1.tar.xz",
-    "hash": "sha256-t4EDiXCc88qzah9P0bJVWBhEzibMlIfL/JVqaOYRQ+I="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/libkeduvocdocument-25.12.2.tar.xz",
+    "hash": "sha256-yIYxGIpbd7Gda5iH8tnWonRaMzmqdtNVVbyRuPQ2axw="
   },
   "libkexiv2": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/libkexiv2-25.12.1.tar.xz",
-    "hash": "sha256-xb1byJT8eHimESutGceNCXihhxUb+1rDlQWMozCQ5lA="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/libkexiv2-25.12.2.tar.xz",
+    "hash": "sha256-uNkU0Dypa04tOhcHr0JJgKfwaFsQkiCyXvt27X53eLY="
   },
   "libkgapi": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/libkgapi-25.12.1.tar.xz",
-    "hash": "sha256-/myDx5/c/MBUqsI6rIdkIsZdEHGIRof/O0Pmi7E2at4="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/libkgapi-25.12.2.tar.xz",
+    "hash": "sha256-QghsP1zsMb48N5tDroDjK+spBVFZ0WcOAK1/CJJjLBw="
   },
   "libkleo": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/libkleo-25.12.1.tar.xz",
-    "hash": "sha256-q5r7w/MR0QAYFdugPW1g7NqOYhnG5DiZ/DpaxO7JQy0="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/libkleo-25.12.2.tar.xz",
+    "hash": "sha256-awVSFLp8XG2nVFS58vDPkCE1Ebc8wYpHlk/1U0B2l/c="
   },
   "libkmahjongg": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/libkmahjongg-25.12.1.tar.xz",
-    "hash": "sha256-bn8w1CU5Xr68+ed0VL58hL4SyTYjhmZEOD4c2X9KU4g="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/libkmahjongg-25.12.2.tar.xz",
+    "hash": "sha256-oetVPDi/LCNnd+HvYOVG/oOrPsPePBaQYqENm4AdzgQ="
   },
   "libkomparediff2": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/libkomparediff2-25.12.1.tar.xz",
-    "hash": "sha256-5zFqyoPxocBiEEz3kggNB4CEHRe9+I6o/LFpaRADAII="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/libkomparediff2-25.12.2.tar.xz",
+    "hash": "sha256-LT30DUuWoAzhndUXmzZEfm7BN9uGVtXrl5wHf8GctkM="
   },
   "libksane": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/libksane-25.12.1.tar.xz",
-    "hash": "sha256-5IXk4YaG9FB1pQtivtyr4SR7rYIi3crhe0mIFvqtya0="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/libksane-25.12.2.tar.xz",
+    "hash": "sha256-gOHtVkk15cdBSXrZEA3PqRreDVIpbPTw98TQgD+QWMg="
   },
   "libksieve": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/libksieve-25.12.1.tar.xz",
-    "hash": "sha256-yNpo9q6O9sc4/5il2HA13euRnI2MqnuNNBNtlxnNSVQ="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/libksieve-25.12.2.tar.xz",
+    "hash": "sha256-5borsdehbMn0XFCCKT/oS9GsI+dY2kJlrupl/wxosnk="
   },
   "libktorrent": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/libktorrent-25.12.1.tar.xz",
-    "hash": "sha256-JqObLnpQJaB9sIwoY4ORqL1MM2C7SlckGVuH2Fburt4="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/libktorrent-25.12.2.tar.xz",
+    "hash": "sha256-Ma3muI0wu99wYtdtzsHqQfsoh96ak/AXUkgZnhMynDc="
   },
   "lokalize": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/lokalize-25.12.1.tar.xz",
-    "hash": "sha256-XUUh3KFEIna3gmGzydgiRdYYQLDCC9rB44lt21+o+s0="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/lokalize-25.12.2.tar.xz",
+    "hash": "sha256-yiI6HjlMPjD/NjPvIP6i1jpaIGAAgyjzjpQmF/Frbs4="
   },
   "lskat": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/lskat-25.12.1.tar.xz",
-    "hash": "sha256-T0E2nMs0RQXZ8jWydTny5iTc8GX5VSFU2/GEqdBuwYs="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/lskat-25.12.2.tar.xz",
+    "hash": "sha256-tphOCBj6BxxUqqnm98tgEW9vAlBfmNxwcYP2fcCnxF4="
   },
   "mailcommon": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/mailcommon-25.12.1.tar.xz",
-    "hash": "sha256-i2c53PdzUZm0eC3RD2xq6Dd0o4M82oawrnpMt95PINg="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/mailcommon-25.12.2.tar.xz",
+    "hash": "sha256-nvzXKI8rZX3xT4MP+Bq80FEchGWBecgafU3B/6N+CsA="
   },
   "mailimporter": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/mailimporter-25.12.1.tar.xz",
-    "hash": "sha256-iKFCkVDW64Eedw1Z0k0YrUPHQjmzpN0OJwcRob3X4gY="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/mailimporter-25.12.2.tar.xz",
+    "hash": "sha256-wsYkNR7rAmSywgy/9o8RwCAvpfI+DZX7nsdglGvENkU="
   },
   "marble": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/marble-25.12.1.tar.xz",
-    "hash": "sha256-CcKoRZZAs7EU6kDYGbxhsAUc+YJXL2GusxwEGQ9Ihxc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/marble-25.12.2.tar.xz",
+    "hash": "sha256-OeKQiiHgv/oltgbmMykCLFvrf9Ce7PvWHamt+QUZCh0="
   },
   "markdownpart": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/markdownpart-25.12.1.tar.xz",
-    "hash": "sha256-bRsB4Q9I8I1qP3N0bhoyhlKBeaRVccrKD49QLio36No="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/markdownpart-25.12.2.tar.xz",
+    "hash": "sha256-02EDfE/XEFNY53kdZlYAVAddjLBLj7SPEXPHLFPreHk="
   },
   "massif-visualizer": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/massif-visualizer-25.12.1.tar.xz",
-    "hash": "sha256-RqW2J2U4VsZUmg1Y3JHucqwI1RxShviJKmTkubDQbhA="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/massif-visualizer-25.12.2.tar.xz",
+    "hash": "sha256-TEojX+9tKVOoHuvk64d8sjgmrkpnzhnNoeTQ7GHbvyE="
   },
   "mbox-importer": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/mbox-importer-25.12.1.tar.xz",
-    "hash": "sha256-oLM+6saJaseZcx2muyuUl0G1z7yrXj/stGnq+bwnVq8="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/mbox-importer-25.12.2.tar.xz",
+    "hash": "sha256-lc1Va4roEtrfgNdSBN8l3YYD49TvP9cCKlMi9vxrgpI="
   },
   "merkuro": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/merkuro-25.12.1.tar.xz",
-    "hash": "sha256-yCSNploSOD4AmPOx0Yy2/5lOjgufwR/CQZ/3INlkTGA="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/merkuro-25.12.2.tar.xz",
+    "hash": "sha256-yEdFp9g1EIA+r6adJ6AhKYl3HJn1cfyDvPcX11G8U54="
   },
   "messagelib": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/messagelib-25.12.1.tar.xz",
-    "hash": "sha256-xwKj7arqdZtDOcZYTm1tdPc0VoD+2CawePURJx1AhP8="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/messagelib-25.12.2.tar.xz",
+    "hash": "sha256-F5VofajQHcFf8/z6mKal2e2pHa/0TXnvNd0iVEyoEp4="
   },
   "mimetreeparser": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/mimetreeparser-25.12.1.tar.xz",
-    "hash": "sha256-IAq+fPx1DC4NY3pTlHtiPTIkYEcFaPeI+NwL//3IMe0="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/mimetreeparser-25.12.2.tar.xz",
+    "hash": "sha256-vdRvER+nB7LC8r1mIa9DbQop68yLmK5aT6ywIhYc2R4="
   },
   "minuet": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/minuet-25.12.1.tar.xz",
-    "hash": "sha256-1W77lkvx9MS7htNygcMtD25DRTYqR7YRGW41/odBONE="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/minuet-25.12.2.tar.xz",
+    "hash": "sha256-DuoicfgjO+tma+N5ySSTekXPo5eD9jPrVxgwQgLCk58="
   },
   "neochat": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/neochat-25.12.1.tar.xz",
-    "hash": "sha256-BpwcH9At5F1wXKYknVFT8ETIxCZ7NaZNW2kMDyUnRaI="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/neochat-25.12.2.tar.xz",
+    "hash": "sha256-6XyJw5Yo63eXcTW0L3dDU8DAX3R1n9O37tF/BCxPtiY="
   },
   "okular": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/okular-25.12.1.tar.xz",
-    "hash": "sha256-mJBExkSJ8DSVhOVKPfISmE6juLEwuOLfeihd+ksW5us="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/okular-25.12.2.tar.xz",
+    "hash": "sha256-nISoD+Kj3QmQtWQykSJEtvV2GhpqvaRS89pufmqIk38="
   },
   "palapeli": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/palapeli-25.12.1.tar.xz",
-    "hash": "sha256-dvT/K8vc6idvoIrWNL7CLSYZ8OgltNI+aSVQMIUPx48="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/palapeli-25.12.2.tar.xz",
+    "hash": "sha256-4p7LqCkk0kKvCxWSpUWnIlXvIFPYaNHN6UXT1tMUZRg="
   },
   "parley": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/parley-25.12.1.tar.xz",
-    "hash": "sha256-jHluORnK5cx+lNY7eBG8FtfW2le/cIZoXNp4JGmKrT0="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/parley-25.12.2.tar.xz",
+    "hash": "sha256-6qG3fUW9Fy+zQxAF6xQCpVhmgcQLQ96L1CIrlNRcb6A="
   },
   "partitionmanager": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/partitionmanager-25.12.1.tar.xz",
-    "hash": "sha256-+eum4SSpKM/PnuZYhlCCgYvikQU6uB0bpufAifLFluQ="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/partitionmanager-25.12.2.tar.xz",
+    "hash": "sha256-9Xv6KxkEqQBJwViedvyijuiToBM6tG3cDfsANH7FQgA="
   },
   "picmi": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/picmi-25.12.1.tar.xz",
-    "hash": "sha256-HMIYKSuYH7vhHYP9UlQ+R0OncxsoYTkvBaYOrkHn6+Q="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/picmi-25.12.2.tar.xz",
+    "hash": "sha256-eyZNbftvTvqTAyrgnYdjHDIGKyBxiH4/Ny8jkxWK72w="
   },
   "pim-data-exporter": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/pim-data-exporter-25.12.1.tar.xz",
-    "hash": "sha256-0Kj8TCEnru6rue4sWSkPODx7McrxLeyZfWKqusq4OPs="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/pim-data-exporter-25.12.2.tar.xz",
+    "hash": "sha256-GJIYWRljhzBW9zNcKfTz+1wOvoK/RDCnzgkjkrqijKo="
   },
   "pim-sieve-editor": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/pim-sieve-editor-25.12.1.tar.xz",
-    "hash": "sha256-B+PHXmdKYBx3F3eDZN3WgGxHvvArnQIPn2bU0QGRB30="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/pim-sieve-editor-25.12.2.tar.xz",
+    "hash": "sha256-yL/sSCQh0wqnsEPeeHpp4av7ApsMjkAQX9iY5E68DQE="
   },
   "pimcommon": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/pimcommon-25.12.1.tar.xz",
-    "hash": "sha256-QgfsOoRWmdRSeYyr7ZRmMefB7Uqfl9COOOx/Hzv2NRk="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/pimcommon-25.12.2.tar.xz",
+    "hash": "sha256-faMkcQ6mB3+iR+wE22ZsFyNSug5h8d+aoHq3EJrFKQs="
   },
   "plasmatube": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/plasmatube-25.12.1.tar.xz",
-    "hash": "sha256-2emYAgZm2BpVIdnBI0lHXUQHQpq+muN//Tc9AHXEUxM="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/plasmatube-25.12.2.tar.xz",
+    "hash": "sha256-/qMtgvI7rL1uWIBfiiQjGQWUnbcA9W1EVP6D3xmOhsk="
   },
   "poxml": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/poxml-25.12.1.tar.xz",
-    "hash": "sha256-gt84JAnxWo0Cm/dn7kAjUJUjXWcq+2/VQ3YQ36ccWVY="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/poxml-25.12.2.tar.xz",
+    "hash": "sha256-u4uXoYId6zYf7LCp/369++MzD8v5Ul4nDkgSt2dT6DQ="
   },
   "qmlkonsole": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/qmlkonsole-25.12.1.tar.xz",
-    "hash": "sha256-97EB27qvrKNaJBTd52KiwOdAjhiZcpseicqVGUdefws="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/qmlkonsole-25.12.2.tar.xz",
+    "hash": "sha256-tiCcCtnGC9abvoMaChkerYvICZDk/CsYIATFBRBXg8U="
   },
   "qrca": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/qrca-25.12.1.tar.xz",
-    "hash": "sha256-87CkCXGxzlsi/nAFKObSA6ZAPhMEg7xrdy6W3Dap0o8="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/qrca-25.12.2.tar.xz",
+    "hash": "sha256-R3yLg5Fajlbi/nweqJLNsNkoPW6QUQMMx7qb1T/wc7w="
   },
   "rocs": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/rocs-25.12.1.tar.xz",
-    "hash": "sha256-lWS8vjihQ6WRy+YUi0fxJh6FCDgnGsEevEq0Uw5cRB4="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/rocs-25.12.2.tar.xz",
+    "hash": "sha256-IP+D0N2IHErRZwdrneeXb4VgfSwF65FOspO7dSx4VaY="
   },
   "signon-kwallet-extension": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/signon-kwallet-extension-25.12.1.tar.xz",
-    "hash": "sha256-J4D3yZ+da6SUrWlIjB+FDN+yt9JF+jr6EYc2eA5CA8w="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/signon-kwallet-extension-25.12.2.tar.xz",
+    "hash": "sha256-EsoOdc6MdlaSD5R2eW7jKoWHhe1rQhCK4F9V6JU8Xoo="
   },
   "skanlite": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/skanlite-25.12.1.tar.xz",
-    "hash": "sha256-ziRoBtiabQucppVa4uX4IPOSaMon0l07NIo1VFQcuZk="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/skanlite-25.12.2.tar.xz",
+    "hash": "sha256-hsNZlaXIVQ3WEvN5Nhuu4G5PshjT14jMQM6tGu66ZAY="
   },
   "skanpage": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/skanpage-25.12.1.tar.xz",
-    "hash": "sha256-hn54OPtd6ew76qaToLjcaFkIIX4N1WKZTvP6aSr/ySw="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/skanpage-25.12.2.tar.xz",
+    "hash": "sha256-eZLj8HVkukRwCybO/gPwV/zZl2vR5kHasTUfUV+0kYI="
   },
   "skladnik": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/skladnik-25.12.1.tar.xz",
-    "hash": "sha256-mexX10A4lwPM3yNKSk6Rw7BmCFalfpTsmoaRCzsGfwA="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/skladnik-25.12.2.tar.xz",
+    "hash": "sha256-O91Ht2CJZqHuUcskrqB7odPh61gs5uuODc8O61nkSko="
   },
   "step": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/step-25.12.1.tar.xz",
-    "hash": "sha256-3MRSGLhZyRX9erKz3MopmZdFO+xpoa7lQ1AGX8VknsM="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/step-25.12.2.tar.xz",
+    "hash": "sha256-ja/aO8QUGb6DiYWGoEY8IqTzIm13rqgW38oUbrooIB4="
   },
   "svgpart": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/svgpart-25.12.1.tar.xz",
-    "hash": "sha256-8tbM1pRNPHxGxE5mE8xhvUT8h2S90FUQ782/TFoFDNM="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/svgpart-25.12.2.tar.xz",
+    "hash": "sha256-57tSszNObh4R445U7aRRHRNXso3W2T3UdfqQufIjafU="
   },
   "sweeper": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/sweeper-25.12.1.tar.xz",
-    "hash": "sha256-BPKKVzYQypEAElhs6ZGkkO+7yyq+2iwQRzQE7WC3fa4="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/sweeper-25.12.2.tar.xz",
+    "hash": "sha256-40F8x0yi6T3OX7+nir7K+3wjtSoeQzZjvWaxEHv/H4w="
   },
   "telly-skout": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/telly-skout-25.12.1.tar.xz",
-    "hash": "sha256-ARlWYsMCXXLOh5mhphQs73+IV7vO4GO/AOTDkFrMtwU="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/telly-skout-25.12.2.tar.xz",
+    "hash": "sha256-OYamX/wTOm+3mg5ErGZWI6ZS3dDrzJgZMgRkVP6bRGI="
   },
   "tokodon": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/tokodon-25.12.1.tar.xz",
-    "hash": "sha256-sCya0Dy6+cKoS4HWj7BlGmWdJpwlnlJ7ctgLAaqVwTc="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/tokodon-25.12.2.tar.xz",
+    "hash": "sha256-yEsKvJ3zMwYKC0Sl7tktoiCGnZ43r2gAFdZUNUK/564="
   },
   "umbrello": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/umbrello-25.12.1.tar.xz",
-    "hash": "sha256-ExRsp9UQKRlrX/cGo3GDgV7J7vWweTjdEnxJiCT7JAg="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/umbrello-25.12.2.tar.xz",
+    "hash": "sha256-eiAZaQgZum6KE/dV31RPC4BRaaADWmOua9x9xfL1WcI="
   },
   "yakuake": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/yakuake-25.12.1.tar.xz",
-    "hash": "sha256-wfwFtKpO5+uJa6YDKoqqe/Hx2MotxQSO2b+WR10TUio="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/yakuake-25.12.2.tar.xz",
+    "hash": "sha256-wkl4kczC9Z8qHHP8TosZOla0H/gr+HuquvGqhoRkj7I="
   },
   "zanshin": {
-    "version": "25.12.1",
-    "url": "mirror://kde/stable/release-service/25.12.1/src/zanshin-25.12.1.tar.xz",
-    "hash": "sha256-yrZz4SHKrLqp21ID3DB/sTdpbU/2FZaLfuzSFGzvns0="
+    "version": "25.12.2",
+    "url": "mirror://kde/stable/release-service/25.12.2/src/zanshin-25.12.2.tar.xz",
+    "hash": "sha256-Du1rRSa0/eWkJhJ0CCbD6k5TscHosTse6M20NdxfiqM="
   }
 }
\ No newline at end of file
