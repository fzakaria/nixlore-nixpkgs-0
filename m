From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Gear 25.12.0 -> 25.12.1
Date: Thu, 08 Jan 2026 15:21:09 +0000
Message-ID: <478102.patch.9b38b1106fd6@nixpkgs.nixlore.dev>
In-Reply-To: <478102@nixpkgs.nixlore.dev>
References: <478102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478102/commits/9b38b1106fd6d781c96b5997a38e84ca698686d4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/okular/default.nix     |    8 +-
 pkgs/kde/generated/sources/gear.json | 1494 +++++++++++++-------------
 2 files changed, 748 insertions(+), 754 deletions(-)

diff --git a/pkgs/kde/gear/okular/default.nix b/pkgs/kde/gear/okular/default.nix
index 141d1dc24702..03844585e207 100644
--- a/pkgs/kde/gear/okular/default.nix
+++ b/pkgs/kde/gear/okular/default.nix
@@ -31,12 +31,6 @@ mkKdeDerivation {
     ebook_tools
     discount
   ];
-  patches = [
-    (fetchpatch {
-      name = "okular-extreme-downsample-fix.patch";
-      url = "https://invent.kde.org/graphics/okular/-/commit/554b4c12aecd5c84c9d47b29de091af1afe8e346.patch";
-      hash = "sha256-S338z+92nBYMP6uqvk7rP9AsIoZ0JJCVu9Wo4NVSufk=";
-    })
-  ];
+
   meta.mainProgram = "okular";
 }
diff --git a/pkgs/kde/generated/sources/gear.json b/pkgs/kde/generated/sources/gear.json
index d89f3e1af8ac..92d13d79708f 100644
--- a/pkgs/kde/generated/sources/gear.json
+++ b/pkgs/kde/generated/sources/gear.json
@@ -1,1247 +1,1247 @@
 {
   "accessibility-inspector": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/accessibility-inspector-25.12.0.tar.xz",
-    "hash": "sha256-bFlWQfUKjbYUmStf1uWrCmScIm/cabHdmQkNr2Yk/Kc="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/accessibility-inspector-25.12.1.tar.xz",
+    "hash": "sha256-GiSkrqOflUVoEfgpKttF34IuqbB7faXpXzQtyzB3Z3U="
   },
   "akonadi": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/akonadi-25.12.0.tar.xz",
-    "hash": "sha256-idD/yebwZYV+XW/7CF81LJmK4vMcnd+BL1aW09FmYNw="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/akonadi-25.12.1.tar.xz",
+    "hash": "sha256-+g/5AH4PsYA5EaLxpc2t8r8/cUhFpYOHK3h/e1JxT/A="
   },
   "akonadi-calendar": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/akonadi-calendar-25.12.0.tar.xz",
-    "hash": "sha256-uPmLZTFUQuO4Zt2gLs19itxYxJdBPMh/GFzPOCqw6RI="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/akonadi-calendar-25.12.1.tar.xz",
+    "hash": "sha256-pCeJu/Fo3kPukoUoOJd/JZIhjran+mSQzv+LRBdnH6I="
   },
   "akonadi-calendar-tools": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/akonadi-calendar-tools-25.12.0.tar.xz",
-    "hash": "sha256-rHvUxuHSyBfPE+VpXyL6eCjRosK3wULe131WO2Nqh3o="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/akonadi-calendar-tools-25.12.1.tar.xz",
+    "hash": "sha256-Nq7/d1jnIrenkaCIEs8+9OGYOfPaRuAilQEToZPrCLM="
   },
   "akonadi-contacts": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/akonadi-contacts-25.12.0.tar.xz",
-    "hash": "sha256-X1KBhu7Dim+drR2cNn9ZQbnMve531hKfHG5dbxNSVHU="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/akonadi-contacts-25.12.1.tar.xz",
+    "hash": "sha256-Y266oE5bKGFCq1dJopNVBK+fkXpGgS+JVq6jp+YZ5P8="
   },
   "akonadi-import-wizard": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/akonadi-import-wizard-25.12.0.tar.xz",
-    "hash": "sha256-7lNnh/jKT4KZvnKZC5TPJLYWNOTIMY489bahKtUTYos="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/akonadi-import-wizard-25.12.1.tar.xz",
+    "hash": "sha256-LtuPv/TKI/uvVHEM2CSlrFoPTvRNGr1r2SVS31U0qzQ="
   },
   "akonadi-mime": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/akonadi-mime-25.12.0.tar.xz",
-    "hash": "sha256-jd3yQCVfSzLkaX5dqgS8LxTbeJAbUiThvimTWrME9fg="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/akonadi-mime-25.12.1.tar.xz",
+    "hash": "sha256-Nhn5G/UQRnG86W/sKXRuB+v7u+gFWUdnI8jvhEyPB5g="
   },
   "akonadi-search": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/akonadi-search-25.12.0.tar.xz",
-    "hash": "sha256-jcSc9/NAiObeuxOHMU0DO7fc3k2vrXwRe3039KVMuPY="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/akonadi-search-25.12.1.tar.xz",
+    "hash": "sha256-lApKECVFi49HPcswsZxkSUaQAycr+79qTzp1KFRxgSY="
   },
   "akonadiconsole": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/akonadiconsole-25.12.0.tar.xz",
-    "hash": "sha256-GINFkQ9xjxDJ3BG9i3RcGPCr8+Yr40x5eqXugeYehVU="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/akonadiconsole-25.12.1.tar.xz",
+    "hash": "sha256-9F88balMqGnxjoyJEj3/GGp3fefLU6j0rVgJDP3dUvI="
   },
   "akregator": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/akregator-25.12.0.tar.xz",
-    "hash": "sha256-d1LeUp3D0FL0E4nSxup2jHEKztmnaKiKlatQJy3UUZ0="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/akregator-25.12.1.tar.xz",
+    "hash": "sha256-hcHFl5nPc9FdNmoJthYvZPAT3SUxpPJGzgN5GMLQ8es="
   },
   "alligator": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/alligator-25.12.0.tar.xz",
-    "hash": "sha256-5eTAFkch+ywWMYUTiWyrea/OZshSIxRYObTszMDqnRQ="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/alligator-25.12.1.tar.xz",
+    "hash": "sha256-IVisJiWxPvxD8Gqkaq0qdenEqS5BbYJQGPybgFndo18="
   },
   "analitza": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/analitza-25.12.0.tar.xz",
-    "hash": "sha256-7XXsx+hn2A+2wjtAtXzXlL47ebF9OnvdCBqGioqgHr0="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/analitza-25.12.1.tar.xz",
+    "hash": "sha256-hFXHWTOZZpxCBzJRPG2Q88WVsNBjFgkmPUqgUbo49/4="
   },
   "angelfish": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/angelfish-25.12.0.tar.xz",
-    "hash": "sha256-XIBKUQMtpgM3bh/wcQ+t+A1a7oFxUoeLdatRMYtSJcs="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/angelfish-25.12.1.tar.xz",
+    "hash": "sha256-k9AjDQwnOMd4LLUJYjuOa3EGlQsQo6+JHMGCBkCCP04="
   },
   "arianna": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/arianna-25.12.0.tar.xz",
-    "hash": "sha256-A0Mot3MJ+lz85SVLkJs67jaHDlw3KWuQK0pfSH2+Hkg="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/arianna-25.12.1.tar.xz",
+    "hash": "sha256-x2nuOoXthe7BZRFVUTxhdk+5C0WLnnSLr8x80QL4cVg="
   },
   "ark": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/ark-25.12.0.tar.xz",
-    "hash": "sha256-oRB+AQSfNFeCwgsquuMXHstuljuwL/u4FOA1ewJLtcA="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/ark-25.12.1.tar.xz",
+    "hash": "sha256-6ZYf/fqQiVnOxl1ENXLLjM7aqNYmUfKl9tcs+Vr/J/4="
   },
   "artikulate": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/artikulate-25.12.0.tar.xz",
-    "hash": "sha256-wAslVXw1WVp1rrQe6WmlUCKe/UXu3T2rceYPM3asYaY="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/artikulate-25.12.1.tar.xz",
+    "hash": "sha256-3gihG8elq0O5GzjFA1JNNWpuPe6waLM6/XAFKdv/rEE="
   },
   "audex": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/audex-25.12.0.tar.xz",
-    "hash": "sha256-imIVuFoxXh1eSOfYetYapZadbCtUOokUJt5TSVm6fLg="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/audex-25.12.1.tar.xz",
+    "hash": "sha256-358Y0L/O9aDzLHWzd++FXc6ZmiUkPYHNA9YTh3xvlPM="
   },
   "audiocd-kio": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/audiocd-kio-25.12.0.tar.xz",
-    "hash": "sha256-6QrXfkbPXKkfkcnq6k8hQghU0Sv5LpHxBAW0ogSVVoo="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/audiocd-kio-25.12.1.tar.xz",
+    "hash": "sha256-eWAe14jFc55c8YnrR6aLA5SXXtREHu35avA9C3t7Phg="
   },
   "audiotube": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/audiotube-25.12.0.tar.xz",
-    "hash": "sha256-LYfq20L+RS0BcSBs46HmACZ64VLHWrWH1L9glPS/G3M="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/audiotube-25.12.1.tar.xz",
+    "hash": "sha256-VUnCrc+He/dod2pP/IOUWnalGaQiszd1i0r6lvnBfKc="
   },
   "baloo-widgets": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/baloo-widgets-25.12.0.tar.xz",
-    "hash": "sha256-jt+FX7k0e+00jIviuvwB0YOAp4h6Javi5xbAoR2ab4M="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/baloo-widgets-25.12.1.tar.xz",
+    "hash": "sha256-ZlqVCG8pEwVNWmYElOV94w+HfP5I1g8iSyHDGx6+MGk="
   },
   "blinken": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/blinken-25.12.0.tar.xz",
-    "hash": "sha256-qIeNVt18MbXV1T6A4juQEAqZkVLjh9CNqtoFh7LDVts="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/blinken-25.12.1.tar.xz",
+    "hash": "sha256-8Qgsxhbw78LNE2amFCTrTHiZAKb9BSUO/oygWOMwkr4="
   },
   "bomber": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/bomber-25.12.0.tar.xz",
-    "hash": "sha256-OEz4Ai0LVBvuCFETWXdBfFogW6Knhp+YZvwFTCFNHh0="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/bomber-25.12.1.tar.xz",
+    "hash": "sha256-iKcCn5WZNCg4DK3VSZhks47Mc00c+XAWFbIKwtadWiY="
   },
   "bovo": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/bovo-25.12.0.tar.xz",
-    "hash": "sha256-dtvYXrqSYpUJWVBEfSt5Ya+INfE6DDb5d8nDeOECJ5s="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/bovo-25.12.1.tar.xz",
+    "hash": "sha256-ylussBRAja5TuxhVVOaYfKwnC8QKURIQpnSp3d9LR/U="
   },
   "calendarsupport": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/calendarsupport-25.12.0.tar.xz",
-    "hash": "sha256-G2+fEWsXZ0dXYgDk5xwnlD18LlbtjT1QdF3epOBmtnE="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/calendarsupport-25.12.1.tar.xz",
+    "hash": "sha256-lhIEZslv13i+aoXIm2A2ZesXgXxjiFgh3RJZHHV2yAg="
   },
   "calindori": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/calindori-25.12.0.tar.xz",
-    "hash": "sha256-hgcVWX0hGhDMG+4tyjVOLm/F0jWwg3cfVX6JxFc/m7U="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/calindori-25.12.1.tar.xz",
+    "hash": "sha256-1b4uulsFFlIF1eUUOoAwqeEjPKST/8KpHqI8heJM7SY="
   },
   "calligra": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/calligra-25.12.0.tar.xz",
-    "hash": "sha256-DhWQlhExxcp2kPbWkRMSObaFQD0U80bAE428fi+Kafs="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/calligra-25.12.1.tar.xz",
+    "hash": "sha256-ufgqS6Ck+fB1ECGSvTM9Q9lKMoTJRxQ5zDx5/ecd6IY="
   },
   "cantor": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/cantor-25.12.0.tar.xz",
-    "hash": "sha256-Byo7viOGVEBPF/71HE4KrbG3hi7tjrj5/tfUJiiALYk="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/cantor-25.12.1.tar.xz",
+    "hash": "sha256-7LGGvZIZMJjve8YvqT+YDAANi3vPPEVqB0NqHRSM9ek="
   },
   "colord-kde": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/colord-kde-25.12.0.tar.xz",
-    "hash": "sha256-c8FCQeseaI9KIxOJtywmZHqfOngfpI34wZy5Cs6izIM="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/colord-kde-25.12.1.tar.xz",
+    "hash": "sha256-98Ip664MauXXnR74LA/cuOwpqEy4Tc7RGSr2Knc/l/g="
   },
   "dolphin": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/dolphin-25.12.0.tar.xz",
-    "hash": "sha256-AtZwWcE8Wkz3SEfw8cDPmm3kc0XKgPLjuluo9AhIG/8="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/dolphin-25.12.1.tar.xz",
+    "hash": "sha256-hjFTJ0IhdaSD4+/GH35//5VNT3YO/c//X4cTo9ENtmQ="
   },
   "dolphin-plugins": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/dolphin-plugins-25.12.0.tar.xz",
-    "hash": "sha256-9u42YKdGvT0JPECs0QKy4e6kUWHNBh1upNwYc8sqnGw="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/dolphin-plugins-25.12.1.tar.xz",
+    "hash": "sha256-w213Vq/dMoa/YfQYQSIgPCDto7zvxLIDsnsFOVxFnOc="
   },
   "dragon": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/dragon-25.12.0.tar.xz",
-    "hash": "sha256-zvMmhMwZfwxWGysY3fU7s6ms8KjJziKY3IhJMe9G7pk="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/dragon-25.12.1.tar.xz",
+    "hash": "sha256-9/dRpLbL8/GwKvwhXs/qMdDL6sTH6K3W5QoMvq//CUg="
   },
   "elisa": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/elisa-25.12.0.tar.xz",
-    "hash": "sha256-3EcGcueQztHkyqzub7QWVVUmgvNLGj6iq/4ACd0yogs="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/elisa-25.12.1.tar.xz",
+    "hash": "sha256-dtPc7682YMg42dV1HULrnbL4TDB8YncHExlHgu4AGp4="
   },
   "eventviews": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/eventviews-25.12.0.tar.xz",
-    "hash": "sha256-OZlITWv03dYRnbYHrLXdfYHG3qt/j1G6nRz5Ao8Yh0A="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/eventviews-25.12.1.tar.xz",
+    "hash": "sha256-TGEEHECg2u96w2xrYEEHLws0zPVIgyMXgVSTWs19hzM="
   },
   "falkon": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/falkon-25.12.0.tar.xz",
-    "hash": "sha256-bZtNuhveDQRXBzbte7m8EojNf7lLT/6TSpkJErm3qVk="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/falkon-25.12.1.tar.xz",
+    "hash": "sha256-Zc9oI4vIr6T6YZKnAa1IedSbRDNk+k4tEcTHH7ZVdbs="
   },
   "ffmpegthumbs": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/ffmpegthumbs-25.12.0.tar.xz",
-    "hash": "sha256-5HhO79GvV+0GYJLOWRvOhRXP/aXZlmjX5xka8FzMa88="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/ffmpegthumbs-25.12.1.tar.xz",
+    "hash": "sha256-q4JDPP2i+yh2fnud4J6ktrb20aujZ+n8d9789FF0jF8="
   },
   "filelight": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/filelight-25.12.0.tar.xz",
-    "hash": "sha256-NVOGzBDoiAjuv3b7yECUvCS5DXav4oqb2kG2tJOBpas="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/filelight-25.12.1.tar.xz",
+    "hash": "sha256-yGG6wATJ5H7nSxNHsWz1FJixtQgZ4wHQJ7ijF8orNuo="
   },
   "francis": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/francis-25.12.0.tar.xz",
-    "hash": "sha256-jgLEvfXEoubuxM8j0gAw+a1Nrgz96frVOlInrDdu+Os="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/francis-25.12.1.tar.xz",
+    "hash": "sha256-TQf6X73t996iGjy33NN5MXsLxQEp/Z0VKagPjVNH8mk="
   },
   "ghostwriter": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/ghostwriter-25.12.0.tar.xz",
-    "hash": "sha256-1enTy230FTxkM7dnLQEYpinbbL2skv4V+18j6CTBGhI="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/ghostwriter-25.12.1.tar.xz",
+    "hash": "sha256-3IskzUiNu8ftPC1+zDerR15prA1lxM/dgzop9BeZeSw="
   },
   "granatier": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/granatier-25.12.0.tar.xz",
-    "hash": "sha256-p0ns1FsrV3e7F/ZxhVcsTfengwu74JJi8kzdF7Y4DkY="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/granatier-25.12.1.tar.xz",
+    "hash": "sha256-p9opRpUznqy1JzZH+qRatvaQDfq/ZrtWOMaYHRV9wtI="
   },
   "grantlee-editor": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/grantlee-editor-25.12.0.tar.xz",
-    "hash": "sha256-R9LNJq93FlS0gjXA45kvlugtV1mgYNRw/LyCKOeKuzw="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/grantlee-editor-25.12.1.tar.xz",
+    "hash": "sha256-BV+Qq92GGNGThhrwDCscJPcEWP1SHXAnGKJY+f4lMmE="
   },
   "grantleetheme": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/grantleetheme-25.12.0.tar.xz",
-    "hash": "sha256-H+Se8Ebf93LjcARfOccLyYcxDoY/nSDZRs03y7OLXEc="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/grantleetheme-25.12.1.tar.xz",
+    "hash": "sha256-HK9Sa5MSf7NTumINZBnoVUxcxvuNU0VGTPUsTSFemM8="
   },
   "gwenview": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/gwenview-25.12.0.tar.xz",
-    "hash": "sha256-zzKKVoxe84XIrQUAuIXRMEndWZSS0kefXYMeI0EL94w="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/gwenview-25.12.1.tar.xz",
+    "hash": "sha256-av+f3/2zvDLdeDhxxIC1PU+8kRuoPVqkFLkcIraTkvw="
   },
   "incidenceeditor": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/incidenceeditor-25.12.0.tar.xz",
-    "hash": "sha256-baIc5GY64RuvAGh9QiXGXMqBzq6cpDaqz7aE5xca588="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/incidenceeditor-25.12.1.tar.xz",
+    "hash": "sha256-mhIcrdXnmzbcv5NIfBps5cjhOXtdOTjJYKjYMIdyrNQ="
   },
   "isoimagewriter": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/isoimagewriter-25.12.0.tar.xz",
-    "hash": "sha256-uqqMYZdHy/emW26D6kUJIaE3/j43QomoC3zJ2o5187k="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/isoimagewriter-25.12.1.tar.xz",
+    "hash": "sha256-yxUSha3K5wkjKOzq1vK+Zr/acdVHXRqOt8NxRisjrMg="
   },
   "itinerary": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/itinerary-25.12.0.tar.xz",
-    "hash": "sha256-9kxjS7UhpGBKTrKNoqmkmJqe/byBsKOdepwjiQXioLw="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/itinerary-25.12.1.tar.xz",
+    "hash": "sha256-YUZK09BoDebX0qftNHFWOCRkETuTYtfpvZSrmTN/zGw="
   },
   "juk": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/juk-25.12.0.tar.xz",
-    "hash": "sha256-qy1yAc1LD2TOjeXOXrOBrnwyOtiGckh0alPGwbteS9o="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/juk-25.12.1.tar.xz",
+    "hash": "sha256-irBLPlg3gYap+V/Ah581dg4lk+05cwdupe7fq5pCyt4="
   },
   "k3b": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/k3b-25.12.0.tar.xz",
-    "hash": "sha256-XS3LLHBysYLqAlbzuE/3gIexorBpm9+1c3ChaX7z9YM="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/k3b-25.12.1.tar.xz",
+    "hash": "sha256-fTryOChbEpo2h3EhsuTP0FcgcqtmAa2heLKWH1K7SW4="
   },
   "kaccounts-integration": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kaccounts-integration-25.12.0.tar.xz",
-    "hash": "sha256-1sY+V3duOFG1WabmS/DeRl0sx1HvoH0SsMKpBB6/RxE="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kaccounts-integration-25.12.1.tar.xz",
+    "hash": "sha256-pElCboSbBWJiJYXRGhL4tAe7+c06mICDto8Xpldye0U="
   },
   "kaccounts-providers": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kaccounts-providers-25.12.0.tar.xz",
-    "hash": "sha256-qR+2aQR8ZFYR0St3El1gvGsT9lBDvUN7vmi5A1f9sow="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kaccounts-providers-25.12.1.tar.xz",
+    "hash": "sha256-Loupc0XyJpeMbPNJD6R5eoQpjoHS1OXpWGWSFRfl6qs="
   },
   "kaddressbook": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kaddressbook-25.12.0.tar.xz",
-    "hash": "sha256-j8lxInwa4dBZrfjk0hfy0/rKymn91Jea9z8Je5QX2V4="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kaddressbook-25.12.1.tar.xz",
+    "hash": "sha256-WMnG/sLZix2hO71jU6UvgKBMsOWIPi+q3GE5EpGlFjQ="
   },
   "kajongg": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kajongg-25.12.0.tar.xz",
-    "hash": "sha256-slektzNijcAte+/NzkqXpTljpnQPO3ERuZBYC+S2mBs="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kajongg-25.12.1.tar.xz",
+    "hash": "sha256-QQIQV1r3EtjN9S5djV/ZdraeL7l5aw3Wzp4tdiAv+qg="
   },
   "kalarm": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kalarm-25.12.0.tar.xz",
-    "hash": "sha256-gL2cxV/KkWU8F1fx9ReyeyPQxeKHlvhMg9OWEofh8d4="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kalarm-25.12.1.tar.xz",
+    "hash": "sha256-w0X58EGa4xHUs8CNsaP/v0n3RzcofVPyMlLe8+kVfN0="
   },
   "kalgebra": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kalgebra-25.12.0.tar.xz",
-    "hash": "sha256-+1eV2e/gPe2Pi2sZ12cwIEkThB3ICfBvpFP2mudDfNU="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kalgebra-25.12.1.tar.xz",
+    "hash": "sha256-5lhHxRiA2byGo5cyJsbr68KuFNaWrqS8lwS4fspVeZ0="
   },
   "kalk": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kalk-25.12.0.tar.xz",
-    "hash": "sha256-bwNpkZYUatnk568gyOxBAKCQu+HOsWWEuW1P2WqjKc0="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kalk-25.12.1.tar.xz",
+    "hash": "sha256-Uv9qA0lzWxcwypMrkvkUL1InN24RZ1n+dcWkIvnbRsA="
   },
   "kalm": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kalm-25.12.0.tar.xz",
-    "hash": "sha256-2PUuRVtrhDkZK5SSNkE7jmH23pTZ1KHl33vFwfl0Y2M="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kalm-25.12.1.tar.xz",
+    "hash": "sha256-QrGcYCGdRsGUW6AYxmcRWF9z61tSV2nPK1qsDU5oj+s="
   },
   "kalzium": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kalzium-25.12.0.tar.xz",
-    "hash": "sha256-n/U6WOZVpnQFZhhSK3oqRPpUt+H3L5G00gEEwo/oKws="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kalzium-25.12.1.tar.xz",
+    "hash": "sha256-pi6LRvqownM3zwqy2cYCqNDzXAxkHRek5/Kv9uHkuMI="
   },
   "kamera": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kamera-25.12.0.tar.xz",
-    "hash": "sha256-CyQC61dh+cbTNQOYoLepdhURw9+eqcUS8SA8aA/YIrY="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kamera-25.12.1.tar.xz",
+    "hash": "sha256-AdIqwnx9xXXGaou4ls6j27WHYa7c/g6IUhiCJAmIK/g="
   },
   "kamoso": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kamoso-25.12.0.tar.xz",
-    "hash": "sha256-641Zoq7kP1mKNv+2uyc+zNAWflBR9m1wEa90yNcN5q8="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kamoso-25.12.1.tar.xz",
+    "hash": "sha256-t8Vyz2df9OjuTsB7bBdtcvtoOBRsihYADbFIN0//lSY="
   },
   "kanagram": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kanagram-25.12.0.tar.xz",
-    "hash": "sha256-cXXBoQlyOXqCr7D+lW9X2WMlFX+b/VxXQ3mVxUs/udI="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kanagram-25.12.1.tar.xz",
+    "hash": "sha256-dxbg+5FDbgXdMniQRKSuTRYyFn2zt4UPuzFpofAMEMc="
   },
   "kapman": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kapman-25.12.0.tar.xz",
-    "hash": "sha256-SlTWgNNDoe1H/LCYzOtQmeMLpCEbe0dLLL0Ap8XeMyY="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kapman-25.12.1.tar.xz",
+    "hash": "sha256-mAt2PNeIv5B9bHmCNkO2gDWGZCHc/jwQvqAbpuzGtvo="
   },
   "kapptemplate": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kapptemplate-25.12.0.tar.xz",
-    "hash": "sha256-cNaaScUz04cYDocHuHUeUPthW/tgUjHhk+miPZ68u34="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kapptemplate-25.12.1.tar.xz",
+    "hash": "sha256-JFi6A+a2Mv/dP7aP33bplehMf3mDImSdmKZN9Wi/tGo="
   },
   "kasts": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kasts-25.12.0.tar.xz",
-    "hash": "sha256-z/JTdCKpdSnlWjwrn1fjPgrmdXSWWD+xK0UCZklpUoI="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kasts-25.12.1.tar.xz",
+    "hash": "sha256-6LegJOETuQR5M8TlAvv7D1qBTiQ+qSMCwpq9ZiaWhmI="
   },
   "kate": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kate-25.12.0.tar.xz",
-    "hash": "sha256-6kFCxA7rOSrtUzVIVaAOPIFsRX3+JVtAfF0wyGk3f1Y="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kate-25.12.1.tar.xz",
+    "hash": "sha256-EyMBTKQFSsYk3VgFwRKLpmaoYa4sOiL7oecD30L5KEQ="
   },
   "katomic": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/katomic-25.12.0.tar.xz",
-    "hash": "sha256-M/oDzHmfc4HQ4CgXnEUVlPIi6fqkjaaWBgaD7Py8fBE="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/katomic-25.12.1.tar.xz",
+    "hash": "sha256-xHt+NXFoTNOe7cb1aw9AZXQSQlWlFnZ4U10vk9jsJKo="
   },
   "kbackup": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kbackup-25.12.0.tar.xz",
-    "hash": "sha256-kWYcBkqXv///TxnbHU2k6geTxoTRrJEyHFgdMAoxTNA="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kbackup-25.12.1.tar.xz",
+    "hash": "sha256-rQrLYflyYLiPsrzWeodqOkK8h28/FBafoHvAy3Y+qgU="
   },
   "kblackbox": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kblackbox-25.12.0.tar.xz",
-    "hash": "sha256-y6V3DhsCuQtPMiYjwA54lQwfzPFq+YyOC123QxZnggI="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kblackbox-25.12.1.tar.xz",
+    "hash": "sha256-871/NBVeMKIM1uqI8p+lipmtv+2TsQZA3bfuUtEyo8c="
   },
   "kblocks": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kblocks-25.12.0.tar.xz",
-    "hash": "sha256-nU9498kODpAz4jADTlJ9ZLu2rnBVL/QmrUByeJkeUFg="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kblocks-25.12.1.tar.xz",
+    "hash": "sha256-hbE7LDyQCp73GfeyqJNPwN8N/3hTv8auTkQYCkqkdPw="
   },
   "kbounce": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kbounce-25.12.0.tar.xz",
-    "hash": "sha256-xWFE0Cu55SSwz7JkpQ4CNvHMJkARgcSyfywzxSDImKg="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kbounce-25.12.1.tar.xz",
+    "hash": "sha256-NFCy2MGZ6H3BzmcyIkoxmg6U+VVaKgv+ZgzNsajnaO0="
   },
   "kbreakout": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kbreakout-25.12.0.tar.xz",
-    "hash": "sha256-9VDPh1Dn+BjmtbYMBOFAJO12CorOcPe5zku4XT1cbR4="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kbreakout-25.12.1.tar.xz",
+    "hash": "sha256-uCFywt63/yvQV7Ux1d4zrKWVU18lzBhZWWTFxXEwDtk="
   },
   "kbruch": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kbruch-25.12.0.tar.xz",
-    "hash": "sha256-A0q3SYD57FiX65bbT20+SlPD1N53NglCYzDyxmcENr4="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kbruch-25.12.1.tar.xz",
+    "hash": "sha256-eZIv0OUoKbuzWVnoGMmqIixyrcX4qOF8Vq4Brzh6FgU="
   },
   "kcachegrind": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kcachegrind-25.12.0.tar.xz",
-    "hash": "sha256-dmlv3t0K3WJpEZG8xR7eOc1C7jGhck3kPziky7W9/Ag="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kcachegrind-25.12.1.tar.xz",
+    "hash": "sha256-8pHN2tcS6E3rGSAqqGQdaVDP1SIo318zQbdr/Fdoc30="
   },
   "kcalc": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kcalc-25.12.0.tar.xz",
-    "hash": "sha256-QxgTaPYwMFAyFyK2NEihFUgH00AT35l+DorIsdBdPww="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kcalc-25.12.1.tar.xz",
+    "hash": "sha256-NJ9CNbFJX2CcSH+k9UnO5GmgWC3Lp7ez77zRyr3DlAU="
   },
   "kcalutils": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kcalutils-25.12.0.tar.xz",
-    "hash": "sha256-QwSBNOBV/6PnV/3jTr0b7eyN/28mjnPscMjO/7lDPMA="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kcalutils-25.12.1.tar.xz",
+    "hash": "sha256-WcIjEBHyoePnS05jxTSx4HKUrIQhDDcp9ahoJ6Ru9VE="
   },
   "kcharselect": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kcharselect-25.12.0.tar.xz",
-    "hash": "sha256-yudTTHgwmYtUheV+wrMxwSsN9gIhNRbAu422guNP+NM="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kcharselect-25.12.1.tar.xz",
+    "hash": "sha256-qHhqb3Ft3jeIW9nQMMGAv5lUJtIEIiUYYc728IWzYYc="
   },
   "kclock": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kclock-25.12.0.tar.xz",
-    "hash": "sha256-iUekqVEOLZ+uSSOMwmfAFcwbHJHgLNBy8C2n8CBSryM="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kclock-25.12.1.tar.xz",
+    "hash": "sha256-4DZ9mgidJihExOkl3XobOQV+JYS3hvxkCmA+3y5yMzU="
   },
   "kcolorchooser": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kcolorchooser-25.12.0.tar.xz",
-    "hash": "sha256-+emXHtoXXLQG5sCSqlS3Tgi7hPC2PJya+uoRAf83Z/Y="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kcolorchooser-25.12.1.tar.xz",
+    "hash": "sha256-RflYEPLSHFcZEoWSZFIeItd7pNhJPNR0AvIcKffgAb0="
   },
   "kcron": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kcron-25.12.0.tar.xz",
-    "hash": "sha256-7y1o2rqiNGGKpn5pB3+ZOmySAXsdR0/DPFXgMAaHGIA="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kcron-25.12.1.tar.xz",
+    "hash": "sha256-c9cjekQoNs/fG3hvSg9Jwg5ZOe9QJ1OSjxvrb6SeohI="
   },
   "kde-dev-scripts": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kde-dev-scripts-25.12.0.tar.xz",
-    "hash": "sha256-cds7BjeemO+nZWHwjFzYyngKXWRGXkbVUIopny92BJw="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kde-dev-scripts-25.12.1.tar.xz",
+    "hash": "sha256-hJ7TMTDCjHwf7/WvO7EKWkSCN6UUgac1jFoouaYur3Q="
   },
   "kde-dev-utils": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kde-dev-utils-25.12.0.tar.xz",
-    "hash": "sha256-oORc3CBpsRGJWiuPnV+yr9Q2zDi0lrw7ow0umk3vQAw="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kde-dev-utils-25.12.1.tar.xz",
+    "hash": "sha256-0id9y/2Ll6BppKXddM2xf9pg1BVScivTj3JLjf+z3fk="
   },
   "kde-inotify-survey": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kde-inotify-survey-25.12.0.tar.xz",
-    "hash": "sha256-zyTNVgmvuy88cKDBAbxBoeUKrt5LFUT5GGEZ7l1+Ua4="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kde-inotify-survey-25.12.1.tar.xz",
+    "hash": "sha256-RNx+gIY+ZUeSDp3nwLnSHSqbnos+s19ta+a79wjqaPE="
   },
   "kdebugsettings": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kdebugsettings-25.12.0.tar.xz",
-    "hash": "sha256-0ZfGsVJJNRGyMlQ9OujHTs43tb2zjdbXyjiaJwnQyck="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kdebugsettings-25.12.1.tar.xz",
+    "hash": "sha256-yKVxSd8BKkeWaRHgkfZV47HBwHXn8Ez0vNzvokDKEsk="
   },
   "kdeconnect-kde": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kdeconnect-kde-25.12.0.tar.xz",
-    "hash": "sha256-D/8k03HM/vyFjX1uAThcTVfcQL9G1nAqNNG/ZyfMcqg="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kdeconnect-kde-25.12.1.tar.xz",
+    "hash": "sha256-fWOFe34cJ6ANvbqyb6OE/H2Tv+MtgrlZQ6lE1He+Wtc="
   },
   "kdeedu-data": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kdeedu-data-25.12.0.tar.xz",
-    "hash": "sha256-FAjaXTEzFFs7AiwTQ0diCYUBHKCBXZn2yAWx/CRIrh4="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kdeedu-data-25.12.1.tar.xz",
+    "hash": "sha256-6rspwNppkWGIglaYcxSnUQ0aIxKEBOpUtwoMkJiLYL8="
   },
   "kdegraphics-mobipocket": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kdegraphics-mobipocket-25.12.0.tar.xz",
-    "hash": "sha256-9RX2Qn4lP4xYuaj+ZP5uplqsnngOSxm14M4pnzKScA0="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kdegraphics-mobipocket-25.12.1.tar.xz",
+    "hash": "sha256-Mn+uAT4GsmM2+tEpp0G2ufkxoTSPUXStPMJ5IHNd0uM="
   },
   "kdegraphics-thumbnailers": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kdegraphics-thumbnailers-25.12.0.tar.xz",
-    "hash": "sha256-Hn7mYg2e8Cq87tW66xJ1YK9T/n6zeMoWkrEv2knN2rU="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kdegraphics-thumbnailers-25.12.1.tar.xz",
+    "hash": "sha256-OxgGGYWI7LjNJ//laZnVOEoZ7z7Gvg388E1nlH2q1/k="
   },
   "kdenetwork-filesharing": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kdenetwork-filesharing-25.12.0.tar.xz",
-    "hash": "sha256-GvHw8VddWUc6paLKg2r83xcMHCLhXCmMXt0Ap9H9TLA="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kdenetwork-filesharing-25.12.1.tar.xz",
+    "hash": "sha256-QJxXAgMJ9/7hFnCFi513vcYCY8xdBEm19E+yfN8e+E0="
   },
   "kdenlive": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kdenlive-25.12.0.tar.xz",
-    "hash": "sha256-yv7p2Owp6Z9QdyDyjWC/wJY6hzP2eg/9amhCc7gkLKU="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kdenlive-25.12.1.tar.xz",
+    "hash": "sha256-q0DaMYlqHgkx5qzVmCAILA4QzF78WZ1AAl/AoOuAOcA="
   },
   "kdepim-addons": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kdepim-addons-25.12.0.tar.xz",
-    "hash": "sha256-vWdpqeyLlOLLsMsIm1EIyOkH9eL3HIx/Oq9zsQJvD8c="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kdepim-addons-25.12.1.tar.xz",
+    "hash": "sha256-t2y4AbFROmbv+0mgFgwGlk1FJc/4iITBZq3lJ6s60Sc="
   },
   "kdepim-runtime": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kdepim-runtime-25.12.0.tar.xz",
-    "hash": "sha256-F1noziYQWXrkR8baZPAreTsKdwK6u0Enoe1xap4OQUg="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kdepim-runtime-25.12.1.tar.xz",
+    "hash": "sha256-HnJs57YBvqyH/sCkKnvkZjim09bZdN/Ow3qWfw/Nr/U="
   },
   "kdesdk-kio": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kdesdk-kio-25.12.0.tar.xz",
-    "hash": "sha256-OtvMhClEPMmcCjagsQjfC1uFI7b48eahK3Rw9LPCUfU="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kdesdk-kio-25.12.1.tar.xz",
+    "hash": "sha256-RIXNyn3jjFpQ8I082x/1YJUjNfztPMg3RFFWvnOzk6A="
   },
   "kdesdk-thumbnailers": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kdesdk-thumbnailers-25.12.0.tar.xz",
-    "hash": "sha256-f01Ck+PmfN0D0ZcchfSPTCp4jCmV3g9ewf+76iS9ct0="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kdesdk-thumbnailers-25.12.1.tar.xz",
+    "hash": "sha256-WYBidUSXEsMux8Uv+TukrLpAAZZHaFWWSVVRfOYPZLo="
   },
   "kdev-php": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kdev-php-25.12.0.tar.xz",
-    "hash": "sha256-f76Pa2gUY29mQPKzFDaaIlUeNP9ab7fSZuFOIPKCO80="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kdev-php-25.12.1.tar.xz",
+    "hash": "sha256-7+NHbVzvwGvpt3tP6IOV5LTcWJFBHIclXghWNgNFvgs="
   },
   "kdev-python": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kdev-python-25.12.0.tar.xz",
-    "hash": "sha256-+zezaFVkgzZGbs3JSLNx6w2r4wsS4xMTfKL2nbYCuR0="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kdev-python-25.12.1.tar.xz",
+    "hash": "sha256-EdQZUhdGzl5ovlMCBqJaheXFxObdPIeTLB8JIbfaHPU="
   },
   "kdevelop": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kdevelop-25.12.0.tar.xz",
-    "hash": "sha256-7/91i9WGr12CMp0vNAq/5kZnPYn8b1dwg4rqSfc/P18="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kdevelop-25.12.1.tar.xz",
+    "hash": "sha256-RsUcL7sqH3qAZlECBJalPFZbPZgrbUWhUcZm5TWyqK0="
   },
   "kdf": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kdf-25.12.0.tar.xz",
-    "hash": "sha256-RfipRdjlkcqSry6iGioCz3kymmuBHvZ5y5X8Af+gk9Q="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kdf-25.12.1.tar.xz",
+    "hash": "sha256-bplWvC2fqoru8G+NDNpZKrNPHkEX/vpi8y7tKigtPiM="
   },
   "kdialog": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kdialog-25.12.0.tar.xz",
-    "hash": "sha256-7wZLPnuoPhrBhhR7QwxELEchOAHm9mwNPjYXRooAdKE="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kdialog-25.12.1.tar.xz",
+    "hash": "sha256-EC1hNVMbh2LCwzeEQtHP+C89ZxgJcmLfF1AxIeCuKgI="
   },
   "kdiamond": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kdiamond-25.12.0.tar.xz",
-    "hash": "sha256-ar+Ypho/oI926Z/LsUn1++m5ZQZplDA3oPW7HCJRGes="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kdiamond-25.12.1.tar.xz",
+    "hash": "sha256-cBgf7AD93dX9jGplwujFgc7qMuKaDMqSzKSfVWiwvOM="
   },
   "keditbookmarks": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/keditbookmarks-25.12.0.tar.xz",
-    "hash": "sha256-674VmMxtvXinLWNWb9jksISb9LXjvLS7e4tXjxewokc="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/keditbookmarks-25.12.1.tar.xz",
+    "hash": "sha256-srLSM6/5jLeb74lRHi4miP8HEaj17APKl/VEn8m9O7w="
   },
   "keysmith": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/keysmith-25.12.0.tar.xz",
-    "hash": "sha256-KhIlCibBGCXiSlDOsupTj4X5pRvRci5dZVTacl9tzpA="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/keysmith-25.12.1.tar.xz",
+    "hash": "sha256-m0iYeDOYRtGnzdnXs03aT9iJJHjI02qSZ9y7fWjayBQ="
   },
   "kfind": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kfind-25.12.0.tar.xz",
-    "hash": "sha256-U9B9zF8ZeRWgcDpbqok41zhhlh2cWaM7yyGdulF26n4="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kfind-25.12.1.tar.xz",
+    "hash": "sha256-lg0leCWy/5kymCO+Wllkg2wug+QygN33lsj58WgfjPQ="
   },
   "kfourinline": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kfourinline-25.12.0.tar.xz",
-    "hash": "sha256-wOaQ3mJRHkfj8jhiUgRXMo3f4XOTli6Dk8EXHAZQxaI="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kfourinline-25.12.1.tar.xz",
+    "hash": "sha256-0zmg+JvkNJpafYus2wAs+jEYW1nv7LUTjR3RZ96LkZE="
   },
   "kgeography": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kgeography-25.12.0.tar.xz",
-    "hash": "sha256-jJQVRc3u2UfyI6DC/F4iLldIBVnlmG1yj+JjXAnC158="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kgeography-25.12.1.tar.xz",
+    "hash": "sha256-1nZIIixKKPP2UcNdcX3T+8i9xCCvHhwxmNFAu3ZaOe0="
   },
   "kget": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kget-25.12.0.tar.xz",
-    "hash": "sha256-vRDCZsXyK7cWt1WcG5qobNEcKF++dkitDysK6PNXmSE="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kget-25.12.1.tar.xz",
+    "hash": "sha256-0gX4X6co9+i42/kO1iGojNRhv69WKZhlsfJLOrNs88Y="
   },
   "kgoldrunner": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kgoldrunner-25.12.0.tar.xz",
-    "hash": "sha256-7oIxDl5KXzR5RvTWMn0Lppy/iCjvXJJVM9ertQFoirU="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kgoldrunner-25.12.1.tar.xz",
+    "hash": "sha256-6xCus47JTA/w+6TuUGxiOqqIOBDZ+YGN+vq1myH7AQ0="
   },
   "kgpg": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kgpg-25.12.0.tar.xz",
-    "hash": "sha256-XjIuvUlXH6OBxPG5mz70Qdf/rtw1ZOOPNV/FNqSFpeA="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kgpg-25.12.1.tar.xz",
+    "hash": "sha256-t3bvnloQoV4ZXzRrtBEfJh07/tOLaSHrNOnXdhSGLWY="
   },
   "kgraphviewer": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kgraphviewer-25.12.0.tar.xz",
-    "hash": "sha256-wmqy8cY/MO+Qm/Yt0/h4gpR+JDJWtTwB3H1BQscFOPY="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kgraphviewer-25.12.1.tar.xz",
+    "hash": "sha256-XHcLOW4oPiCqEnE0A4OkcwrfUKgbhJA8E60iPpq8LkE="
   },
   "khangman": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/khangman-25.12.0.tar.xz",
-    "hash": "sha256-A0G3/p4ROqMZYClDpiyiqq/9iMiASa/xCYzSJCA0Gvw="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/khangman-25.12.1.tar.xz",
+    "hash": "sha256-lxLcwWm1kkPSoyNAh6PI+lFQDGYGVEMOFsVlcWZ4u18="
   },
   "khealthcertificate": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/khealthcertificate-25.12.0.tar.xz",
-    "hash": "sha256-R8VKrGOqPVIaCCazGvzDXi/PjH9yTXWUeKLYO6zDWJA="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/khealthcertificate-25.12.1.tar.xz",
+    "hash": "sha256-oalvkOoSEKXqDwnlgKpwQ9lNfyY2p8G9QLLI7z+nbgY="
   },
   "khelpcenter": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/khelpcenter-25.12.0.tar.xz",
-    "hash": "sha256-B6UXRIfHYTsVDZiw32G05lcmxJfKOBHiwFTyVJSSfag="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/khelpcenter-25.12.1.tar.xz",
+    "hash": "sha256-aaPNiwM7sRo1cVJy6TRJ/AdK/dqqjDYwpOLj9ilZHlA="
   },
   "kidentitymanagement": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kidentitymanagement-25.12.0.tar.xz",
-    "hash": "sha256-eY4Fm7kiGKJ+/+RArWYWIDpD4E/lUtenuNnpnu8Gtts="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kidentitymanagement-25.12.1.tar.xz",
+    "hash": "sha256-cLZqE8ZKM+U9NUg+ny9CKUCXkUvPV8iYTl8uve2gqjQ="
   },
   "kig": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kig-25.12.0.tar.xz",
-    "hash": "sha256-0KSiBtBp3ef62PHNOD5phSTqBb1QI4pnPylCdpHQqLs="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kig-25.12.1.tar.xz",
+    "hash": "sha256-klk/X7/siQKYBfBDwjZk/eSDHR19YyPiVwfYDt0gPl0="
   },
   "kigo": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kigo-25.12.0.tar.xz",
-    "hash": "sha256-Ion2IHHyRjpuupBRyHrYskV+kxaOluAxSr7tbC6E95U="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kigo-25.12.1.tar.xz",
+    "hash": "sha256-qCURKjezgWe7o/tPEkHsEt0MiRU2JxGg/Em8iDP3BJ4="
   },
   "killbots": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/killbots-25.12.0.tar.xz",
-    "hash": "sha256-aHFbEtKMOWA8VNpyBIl6GcAvg7+HP1Ek+GZFHl4cLog="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/killbots-25.12.1.tar.xz",
+    "hash": "sha256-Z2AQgsv+x0+T7wqBstD4l6PFIdzyRXMJO9/af4LE9I4="
   },
   "kimagemapeditor": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kimagemapeditor-25.12.0.tar.xz",
-    "hash": "sha256-4beaQRRyrHtXwHI9hqHbvCuoV0An9cFXpcgjFQ/f+dM="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kimagemapeditor-25.12.1.tar.xz",
+    "hash": "sha256-X9F5fDge8bbtEqQEkxbvvSb/ygLWK6zmaM76gyjvnEE="
   },
   "kimap": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kimap-25.12.0.tar.xz",
-    "hash": "sha256-xSD02tZMPHGQNbjw7WhCVRqFAIw2U4PLoi7GTMmXo7Q="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kimap-25.12.1.tar.xz",
+    "hash": "sha256-tGbyiOg3EUlPM56AbymviAHbPxOj5KPfqJ8R2fKmN3I="
   },
   "kio-admin": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kio-admin-25.12.0.tar.xz",
-    "hash": "sha256-YbsmucNd0j0YnagF7OlhdKRDI6UmIqnVxiJK1byNWxQ="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kio-admin-25.12.1.tar.xz",
+    "hash": "sha256-qWwOJWQgXECuEnMyMEEEgK2UKdqmSzsK5c27jRuViDk="
   },
   "kio-extras": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kio-extras-25.12.0.tar.xz",
-    "hash": "sha256-RTVj/vhWPmdoDa9azhe08aWr0svfgNUOHPm9rb3o30E="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kio-extras-25.12.1.tar.xz",
+    "hash": "sha256-30ZOPPnug9cvU0bjeUG+0F7qHQ5fSd/YHJQK6uw2nVc="
   },
   "kio-gdrive": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kio-gdrive-25.12.0.tar.xz",
-    "hash": "sha256-Z7PiJj/IxpwGGwllj9d+1QxNjWmjWNQMDm1N3qb5R34="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kio-gdrive-25.12.1.tar.xz",
+    "hash": "sha256-LV9uVxi0czgKvnQKepubbrtDl7iKbFKf4WMsnig2oYI="
   },
   "kio-zeroconf": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kio-zeroconf-25.12.0.tar.xz",
-    "hash": "sha256-InyT4BZz1+tpYG5F/J8QYLDygOh5MTxiOx8kI0U84qg="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kio-zeroconf-25.12.1.tar.xz",
+    "hash": "sha256-c+OhDsfdNEdRhgIOafkGp4OO4XjsWHRrlGZ0R7iLHas="
   },
   "kirigami-gallery": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kirigami-gallery-25.12.0.tar.xz",
-    "hash": "sha256-0Yc5AJ66t3paoMXKDj4wU/9UkWTGpSJmlnlbVjhzplQ="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kirigami-gallery-25.12.1.tar.xz",
+    "hash": "sha256-32UfDVZZm+zBuKkFGBTFCQaKXolvEaoXCvWu07+K1po="
   },
   "kiriki": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kiriki-25.12.0.tar.xz",
-    "hash": "sha256-Vll995EfPKpwv0UnWJqcPnslMj0orKWETcrjT2IJTn8="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kiriki-25.12.1.tar.xz",
+    "hash": "sha256-b7IpdTHxiejJIYaShHtFD9LlAOpSCIOTGeFVWXls4Nc="
   },
   "kiten": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kiten-25.12.0.tar.xz",
-    "hash": "sha256-mFY7Of6uC+AzoPM7tCY3ndif8rPTcgnuvbVZSZC6mYI="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kiten-25.12.1.tar.xz",
+    "hash": "sha256-DvYG8i/Eb6/r0sITGqQI3QYopj7ChRhJUAhO2VXDCdc="
   },
   "kitinerary": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kitinerary-25.12.0.tar.xz",
-    "hash": "sha256-dQlqSVJjQ15uHfrvj5+0j60hUwxIrq66kfc+DThNXww="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kitinerary-25.12.1.tar.xz",
+    "hash": "sha256-oup7bItMo/sG4mwUuq4sI4fEDk00qTg8FYsctIylzao="
   },
   "kjournald": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kjournald-25.12.0.tar.xz",
-    "hash": "sha256-vohxKqHQf81lGfqc9wFByAsmybLdyzEbf4F1oJjJXgk="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kjournald-25.12.1.tar.xz",
+    "hash": "sha256-1DlcsblscuCrbRIP4fjVU6o0bp1DBui0FNKOopG7Jqg="
   },
   "kjumpingcube": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kjumpingcube-25.12.0.tar.xz",
-    "hash": "sha256-l2Q7vpuaFSoCnavBY90s6P1gSNgnH0EX20NTOz2+kTQ="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kjumpingcube-25.12.1.tar.xz",
+    "hash": "sha256-9bdi2n6cim3zv29rBEwZuqtxvc9K0lqM7mCmOwIhe38="
   },
   "kldap": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kldap-25.12.0.tar.xz",
-    "hash": "sha256-sSWbBK+cUD0dmXpx+MlAXCuJlvJ+6O46ZnRj7CYzSlc="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kldap-25.12.1.tar.xz",
+    "hash": "sha256-Bkwvkoc8qoYBdXeMrh5SRkAiwt51xj2mvJKrbaIDkbM="
   },
   "kleopatra": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kleopatra-25.12.0.tar.xz",
-    "hash": "sha256-A1yXfWLmsmNYe5aefe+jGLAXu5pgtzzYEpkHU1jSu9o="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kleopatra-25.12.1.tar.xz",
+    "hash": "sha256-HD06Ny3meIAKgzR5nluM2huWvvidO9Dv6zIaElBAO9c="
   },
   "klettres": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/klettres-25.12.0.tar.xz",
-    "hash": "sha256-MRjc1fvkNFgVEKRMFajV49n27+gZWB7DXnoXgiUETpc="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/klettres-25.12.1.tar.xz",
+    "hash": "sha256-Lf78xFSyrBmUCsUMLGvDhU0GFT7S97OJpru7F66pn24="
   },
   "klickety": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/klickety-25.12.0.tar.xz",
-    "hash": "sha256-+VsNmGIM8v6l008SRO+p58VzKjznmb41o+4YBJIBhNg="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/klickety-25.12.1.tar.xz",
+    "hash": "sha256-OHFoOykUtWEqKpLT4kp2lDnR8u/s1yVeLJy7WLBllMw="
   },
   "klines": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/klines-25.12.0.tar.xz",
-    "hash": "sha256-5wLwTfYRJbnJ29udwPY3xzHmN86vZ5hWJmVlSBWGxcA="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/klines-25.12.1.tar.xz",
+    "hash": "sha256-yaZkgOPTXi2/KlQ43wb/oblcb8WVG+ivU6aYBeGxRuU="
   },
   "kmag": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kmag-25.12.0.tar.xz",
-    "hash": "sha256-Cnx+Pse80mOZFYctBXFlN+6nhUvtLCmXJer8+ky1dG0="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kmag-25.12.1.tar.xz",
+    "hash": "sha256-PlHw+xc0Fhp/97cPAuoAxD89o393iyY69JXwVpAYggQ="
   },
   "kmahjongg": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kmahjongg-25.12.0.tar.xz",
-    "hash": "sha256-ivJK0EZA2jB2zBVV+hsBQ4S5Bre0EaNWZubQB/pU7ro="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kmahjongg-25.12.1.tar.xz",
+    "hash": "sha256-v92ntK/8ipANMt7+Olue0+jLYq/5VyYLrOB3YCkSrKE="
   },
   "kmail": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kmail-25.12.0.tar.xz",
-    "hash": "sha256-YskEthSRsOmJAq7o2GxaSZ6wZw6Zr7d9xP4luv8mZl0="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kmail-25.12.1.tar.xz",
+    "hash": "sha256-f/JfI1qSEGnMXBHuNo1JA2TxO6lNHeKxsqVYT0oPTo8="
   },
   "kmail-account-wizard": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kmail-account-wizard-25.12.0.tar.xz",
-    "hash": "sha256-yFExJKdfb9R7C06E0H1mzt+DtSO3yVBW1Yz4VYGnZb4="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kmail-account-wizard-25.12.1.tar.xz",
+    "hash": "sha256-Tsb0Z5OFCG+3QSE2ryXkr7SWHiL0RCP5MxrkyeVOnOc="
   },
   "kmailtransport": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kmailtransport-25.12.0.tar.xz",
-    "hash": "sha256-SA/92S1lfSrbv44v4Xs/cj/INcE/rD1RnuJlG/wt4b8="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kmailtransport-25.12.1.tar.xz",
+    "hash": "sha256-iU5TeQv6JcLeBEok9Q9lMmAvANGvMUbFEwRnWu63NjA="
   },
   "kmbox": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kmbox-25.12.0.tar.xz",
-    "hash": "sha256-OmoQm9xKFkiRjU0zKqrCRH9ncQ2H7pobz6wWmRuOk+g="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kmbox-25.12.1.tar.xz",
+    "hash": "sha256-CxmBQ3JzpL7YD9garXMu7HpOpBABrWz4PPOJa20VLxw="
   },
   "kmime": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kmime-25.12.0.tar.xz",
-    "hash": "sha256-wh8XsfymgmSHzY4izVUd7pNApSI3xZZwzIxDJlsPRjU="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kmime-25.12.1.tar.xz",
+    "hash": "sha256-yHUo/Wec0nxkuz/ws09PfTUY4/w8npdArQGhR/4DxHk="
   },
   "kmines": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kmines-25.12.0.tar.xz",
-    "hash": "sha256-wVYaXrSW24/H1i1V9DUqYYXt3dUYUxTVfZwVx3Ndyfs="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kmines-25.12.1.tar.xz",
+    "hash": "sha256-/6e8GFFaCZVte+j5OIY/QkyrRvGWgW7oCFaff+mNqM8="
   },
   "kmix": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kmix-25.12.0.tar.xz",
-    "hash": "sha256-r/bALcEd/ULFdVnMTCnZ6mwO3FwYRK52LKcxU7zWVT4="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kmix-25.12.1.tar.xz",
+    "hash": "sha256-m8NcJagZHOqrRBSoCjjFeQQVNoUo/3moJhXX9b2TjGo="
   },
   "kmousetool": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kmousetool-25.12.0.tar.xz",
-    "hash": "sha256-lt8RjeXDHSGzNvAIjMSteBD29+VsWlRrLKhsT1WZDJ0="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kmousetool-25.12.1.tar.xz",
+    "hash": "sha256-z8csHyZKr5dJxJHpfOqxjyMZw7Pg35BOR/eY8rW/PX8="
   },
   "kmouth": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kmouth-25.12.0.tar.xz",
-    "hash": "sha256-84zSe28eMgvDgC/QhFu0/j5tYjol+6KaPEsZ3Ohu+R8="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kmouth-25.12.1.tar.xz",
+    "hash": "sha256-PE9Z//MTT8x2XfR8N40UEjBnNs8GoXiX2j3WyaGqbaQ="
   },
   "kmplot": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kmplot-25.12.0.tar.xz",
-    "hash": "sha256-ivi2IT32qdsCjhSJxKB7+w+zTyiMax6dG7bhXC68Rm4="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kmplot-25.12.1.tar.xz",
+    "hash": "sha256-3aTZXrGH3SIfvA8Hi8Yr1o2lFT4w6wvXB/Grbv6Emzo="
   },
   "knavalbattle": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/knavalbattle-25.12.0.tar.xz",
-    "hash": "sha256-2+vQ0jdO0CoNRwtV1FYTTpwRiXFA/GhzNbIFl1+9Rmw="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/knavalbattle-25.12.1.tar.xz",
+    "hash": "sha256-0LBEQA6uOokxWuVdpXWcBwy4xPac39UsJrsFf5/Qubg="
   },
   "knetwalk": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/knetwalk-25.12.0.tar.xz",
-    "hash": "sha256-CHJYt6EfpTxf9zd9z4nKkyJoO9WHEEKN5bUaH9U45Jk="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/knetwalk-25.12.1.tar.xz",
+    "hash": "sha256-fpHv/EtzNOoZHsOiklGNMKcJh7RPz2ioLuHJBPBrIaI="
   },
   "knights": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/knights-25.12.0.tar.xz",
-    "hash": "sha256-tvWcVbikCqWEjimH4fpPwlzGRyN25dgIjCt9HIgHlG8="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/knights-25.12.1.tar.xz",
+    "hash": "sha256-lGYazOIMIugjm1Z7tFIqbJ7zZ9CAYHc7+yRs8bnnJlc="
   },
   "koko": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/koko-25.12.0.tar.xz",
-    "hash": "sha256-XWwAgrY/hipu/7SZYzstpP1J3W1lEOrnryEYOLS6j58="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/koko-25.12.1.tar.xz",
+    "hash": "sha256-DB58+9WPD15GfxKMiRpflTF2yJmRjVd3G4O1X3Tf9bs="
   },
   "kolf": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kolf-25.12.0.tar.xz",
-    "hash": "sha256-AuyOEPR5SG3CpmJnSV625LtBtZ7bv8/FcNOMVWOiZPQ="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kolf-25.12.1.tar.xz",
+    "hash": "sha256-rBzbGoBKOZJBU/01wcjyO4tmf/vXltZ81PjCR0NdpOM="
   },
   "kollision": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kollision-25.12.0.tar.xz",
-    "hash": "sha256-ms6zjg/DMPVNaoseiP6ulmK8vO+D3jVeDezu4ntHVvU="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kollision-25.12.1.tar.xz",
+    "hash": "sha256-wZwOg3P35rbkqIF8Yf1KUgTec4C4NUmabTTXpbZ77y8="
   },
   "kolourpaint": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kolourpaint-25.12.0.tar.xz",
-    "hash": "sha256-sFlSRZJ18lgPk+EV7BUhqUnf3DrAYstDtcYi4tQg478="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kolourpaint-25.12.1.tar.xz",
+    "hash": "sha256-EfO4UKu10ThziEMrPgJSF1HqlpATEjEPTgsislUPf0Q="
   },
   "kompare": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kompare-25.12.0.tar.xz",
-    "hash": "sha256-hI9cGeXQVHgYRDI89v5bs+p+BVgy2Ef40JvxNymUH0g="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kompare-25.12.1.tar.xz",
+    "hash": "sha256-3+2933xJvDwnhm7XF+FeiC/9RXsXyH7QzRL76zzb1FE="
   },
   "kongress": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kongress-25.12.0.tar.xz",
-    "hash": "sha256-nBQcxDwTHnXKkvM6We0fXXq6PbybheIuKIhETUcgPBM="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kongress-25.12.1.tar.xz",
+    "hash": "sha256-fOR8ZbF5IskSTEpe5C5cNqUUSJhDI/1N19Hzk2B2rNk="
   },
   "konqueror": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/konqueror-25.12.0.tar.xz",
-    "hash": "sha256-MuX2Jwm/rHfOBB/P7+o8yVKvC6a4MrKLTG9lIAHDOKA="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/konqueror-25.12.1.tar.xz",
+    "hash": "sha256-e32pBn5TnOlZ2gsMyNOiMf2EM2+GyiT3ks/E87wix8s="
   },
   "konquest": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/konquest-25.12.0.tar.xz",
-    "hash": "sha256-KAcn3u9BTUE3Uy62E4u8Xo1j7OccW2N85z0/zHL83qQ="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/konquest-25.12.1.tar.xz",
+    "hash": "sha256-mncLgUtLzEZ6+lHGm00khHXhJbTmXMAmZhFpKiXibDM="
   },
   "konsole": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/konsole-25.12.0.tar.xz",
-    "hash": "sha256-v+Oe0iuDDJnjdYOtDmfrKOkSxDI1s6tHiYY3RnYjSjQ="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/konsole-25.12.1.tar.xz",
+    "hash": "sha256-gIxBjZok3QJJ/6xuqMfz1LxtLeEIfRcGK9mxXGDjVtk="
   },
   "kontact": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kontact-25.12.0.tar.xz",
-    "hash": "sha256-xGkWtpF9KWIdKZeN9T469/KxmmaPTuyRvB9tbIpP+S8="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kontact-25.12.1.tar.xz",
+    "hash": "sha256-ThB3w2OXuJ0WEKWoIykSbGqyQb0fL569iqNBtK/rEmM="
   },
   "kontactinterface": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kontactinterface-25.12.0.tar.xz",
-    "hash": "sha256-sPL1yhcXhRgsU7DF97E7/WZ++9EWt2MHNTWF9hl/AmY="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kontactinterface-25.12.1.tar.xz",
+    "hash": "sha256-Q1hcn2ofED0H1es6+jU8rp7+g+dKgI2s7/F9ST2CJAM="
   },
   "kontrast": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kontrast-25.12.0.tar.xz",
-    "hash": "sha256-tz0LU7UKimYCz6Bnlj2Ey++DZ80A+lwER9N1zmH9I1g="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kontrast-25.12.1.tar.xz",
+    "hash": "sha256-vbRH3cbdm7mJqB61tDa7NkGC+OsAwGAcSqK3lwUnolM="
   },
   "konversation": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/konversation-25.12.0.tar.xz",
-    "hash": "sha256-vIqO9JAMB9Jf1VAEmZS1fC0/xy/zcM3plt9XUggaWGg="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/konversation-25.12.1.tar.xz",
+    "hash": "sha256-hm+AKBBXnxhdQsobgGVWHnGK4hUH7kbzskAtdlV57ZE="
   },
   "kopeninghours": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kopeninghours-25.12.0.tar.xz",
-    "hash": "sha256-pOQoDJW9fxt4eSWw4rjFvA6H5ex/NYt/18i3yt+3+kc="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kopeninghours-25.12.1.tar.xz",
+    "hash": "sha256-ZB/9G/1XAuR/OShnR/cvMNEWveJTVr3b0awfsYbViq8="
   },
   "korganizer": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/korganizer-25.12.0.tar.xz",
-    "hash": "sha256-Az+F9h1eaBuqX6S2NfQ5UsxOcf7knl+H7hB2FZauUSE="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/korganizer-25.12.1.tar.xz",
+    "hash": "sha256-QEeInLYtedmo8gYX3qyX45NWDGNGocWIu8o0Jpx3ZWc="
   },
   "kosmindoormap": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kosmindoormap-25.12.0.tar.xz",
-    "hash": "sha256-PLtCGuLkQuv/QYjx1IvLgOXq7CDpmu3hi/kZbR87TtQ="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kosmindoormap-25.12.1.tar.xz",
+    "hash": "sha256-mP+T1AvFGQpb3MzCq4Na9X7rpig+9nPXlfxo2Cm+d/s="
   },
   "kpat": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kpat-25.12.0.tar.xz",
-    "hash": "sha256-SF+G3Z7hA+1eTxAcRWKBva9Qotv9pgKh5UEfsNb9gXA="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kpat-25.12.1.tar.xz",
+    "hash": "sha256-ewa7gLavcc28eaQbg8aWmDLiRXZV84hjxhKNtqvp6ZQ="
   },
   "kpimtextedit": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kpimtextedit-25.12.0.tar.xz",
-    "hash": "sha256-T69psp1pR0Zl4PYtq6MnmjJXa7/z33Z2Z/+BdLn19i4="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kpimtextedit-25.12.1.tar.xz",
+    "hash": "sha256-DnsOYUsxTkkQRyd/ECmQsre4tZWc+ca4PIcpZv9Zn8Q="
   },
   "kpkpass": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kpkpass-25.12.0.tar.xz",
-    "hash": "sha256-WSz6Fuj3x6tpx0mMD6zelyxdmOnPPhmdn109qZs/U/Y="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kpkpass-25.12.1.tar.xz",
+    "hash": "sha256-ROhxaEk5KrO7srrIEtar67ODhDmCwHDyUg402eg1TZc="
   },
   "kpmcore": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kpmcore-25.12.0.tar.xz",
-    "hash": "sha256-9pz8LrA718PA/hxWVUM43TGbub18OgnuhjH+5yDkzsw="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kpmcore-25.12.1.tar.xz",
+    "hash": "sha256-GNHUbRyGbtkxKPWO6YUMmTvAqzdcwnyhzU7CDY/Nxis="
   },
   "kpublictransport": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kpublictransport-25.12.0.tar.xz",
-    "hash": "sha256-Xbu/ojE5UKDU4MuHyMkaJD3mTjeGQ46+kkBUUFfgWjU="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kpublictransport-25.12.1.tar.xz",
+    "hash": "sha256-pGDue6CZfTzo3uK30fROntNdNSFMjcCj2TOull9fNkg="
   },
   "kqtquickcharts": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kqtquickcharts-25.12.0.tar.xz",
-    "hash": "sha256-touLBPK65GuMxgMeXbX5cT0OAaNwlqKtV8bbo9qMaFM="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kqtquickcharts-25.12.1.tar.xz",
+    "hash": "sha256-+z2/ph412FcyWaCN5nfMFNvb1M59jl1kQcJ+lcqt108="
   },
   "krdc": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/krdc-25.12.0.tar.xz",
-    "hash": "sha256-kgzAwFA9FRsAxrWnjH4RDhtZjXdSiMm/0uYRGAC1lkU="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/krdc-25.12.1.tar.xz",
+    "hash": "sha256-U0fhHK8Kdm7RLRJpe3DVMxqRFclLvjMAyOrCgFRzf+4="
   },
   "krecorder": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/krecorder-25.12.0.tar.xz",
-    "hash": "sha256-yBTLW2R0+5tmCvtyF4S5BTdY5bxYeNa8MdJ+6a2pkrU="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/krecorder-25.12.1.tar.xz",
+    "hash": "sha256-49humPe4XU6sq+sK3Ne2fVk12vxZC4jRaYamcIKys+U="
   },
   "kreversi": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kreversi-25.12.0.tar.xz",
-    "hash": "sha256-cKWVUCsM6IwtPw5dTbXlRpIedFpJepZRDxiWtd11gac="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kreversi-25.12.1.tar.xz",
+    "hash": "sha256-Knn7wc6CTaPYdmbgUb6y8ECXfw7yWah+8bdlwrntsl4="
   },
   "krfb": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/krfb-25.12.0.tar.xz",
-    "hash": "sha256-AWoK9UtFHixrRY/4IBDh3qUcXVCL+rMCSLz78lBJLY0="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/krfb-25.12.1.tar.xz",
+    "hash": "sha256-5qQxYf2p8KXPGnUPu5CGYEmqGYqeDDmHrd7VQAnyiWk="
   },
   "kruler": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kruler-25.12.0.tar.xz",
-    "hash": "sha256-xezV9nT+fYW/RPO1O6QwkP6vyOykdbe2oZUfbQQWc9w="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kruler-25.12.1.tar.xz",
+    "hash": "sha256-vHBUjPyBvvwwRVpqIpdzQ1qIYLDkHC3Dh6lRSF+zYYE="
   },
   "ksanecore": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/ksanecore-25.12.0.tar.xz",
-    "hash": "sha256-YX0B2W6ni61MPWgVF+ZLFvA3+co4fCWgXs77xZ482zI="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/ksanecore-25.12.1.tar.xz",
+    "hash": "sha256-X4bhpvNpcOOwqQ4WPxd0a4PgDa9Llno0Loc5RzMdNP4="
   },
   "kshisen": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kshisen-25.12.0.tar.xz",
-    "hash": "sha256-z1WXo+QDXpNP5ayF21hBELJXcpeVjRa0ktuCtcZyZag="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kshisen-25.12.1.tar.xz",
+    "hash": "sha256-Z84LDB4HRygZkgPc3AEDgIM6UriVfMMdcJe3fj1gbIQ="
   },
   "ksirk": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/ksirk-25.12.0.tar.xz",
-    "hash": "sha256-TxbwaAyj8gX0S1OM+jGdGHq65oNwIpRIlhEAKfebItQ="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/ksirk-25.12.1.tar.xz",
+    "hash": "sha256-p7qJ7Or2XolpACC+fJT1ZIfZLs/M6tDvAMrgtTNZD7E="
   },
   "ksmtp": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/ksmtp-25.12.0.tar.xz",
-    "hash": "sha256-FdZuzdxX/jw2ABvsUsc6jGgF4E/oQ9KxM1Oj8/UGGkU="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/ksmtp-25.12.1.tar.xz",
+    "hash": "sha256-P6XePH/YX5tKmaBGt0qZ/QiyCDkEz7sxmVwCkrkogOA="
   },
   "ksnakeduel": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/ksnakeduel-25.12.0.tar.xz",
-    "hash": "sha256-MmIpP4MVPKOUSef67huo072B+8OUg5vEjaWObhzFvJ0="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/ksnakeduel-25.12.1.tar.xz",
+    "hash": "sha256-KZ/XRRg3G6nzDkHTcgF8Vl4wOjf9jCPuZjQ8SvUsMCg="
   },
   "kspaceduel": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kspaceduel-25.12.0.tar.xz",
-    "hash": "sha256-CL3NpOYYfS7JxAPD3iwZt/m5Cni7OzeUpUGPbBEmsDM="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kspaceduel-25.12.1.tar.xz",
+    "hash": "sha256-dWZUzIYY0SCcmroWGJcjtlf4AR+99iDsDpW6rFnaXjg="
   },
   "ksquares": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/ksquares-25.12.0.tar.xz",
-    "hash": "sha256-YDLtgqAjPT7W0jE36Jp2Rf8HHJB3djaiJPgXx44VDQE="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/ksquares-25.12.1.tar.xz",
+    "hash": "sha256-5ykfIRF3f07Y7iOpcVHKEiKO2QmdRuTc/CUmRmEF3M4="
   },
   "ksudoku": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/ksudoku-25.12.0.tar.xz",
-    "hash": "sha256-Y1XhFpMjKwbwwEiOkEkp+nlYL5miiLzHi/o/C6DTdsc="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/ksudoku-25.12.1.tar.xz",
+    "hash": "sha256-Hb10WUe/eoKJL2SKctSmy0IYTdaLj+XMWbOdta77m/c="
   },
   "ksystemlog": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/ksystemlog-25.12.0.tar.xz",
-    "hash": "sha256-xnKH2bgATtR4dRgVOZjeM7ytEBXZiWvySQDh8FVX3yU="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/ksystemlog-25.12.1.tar.xz",
+    "hash": "sha256-L1KsycT11KWLych/NFyZUenPMRcodbzkllGhLWG7Yf0="
   },
   "kteatime": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kteatime-25.12.0.tar.xz",
-    "hash": "sha256-6ydf5em3hz5rPsdGKEhs+BHBD3+93X4vBB7kq+QQh5I="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kteatime-25.12.1.tar.xz",
+    "hash": "sha256-//kDL6ABuZvyZG6RnX/COF48ripxKRj0cfZB13to3H4="
   },
   "ktimer": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/ktimer-25.12.0.tar.xz",
-    "hash": "sha256-kt4eFpn6WpMEwpHfL5Tf6JMfxbueqJ1nX7RVLn+OglE="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/ktimer-25.12.1.tar.xz",
+    "hash": "sha256-tUwEuewXqCpPDgzMfawktmhGKi7yKTgOyXBN4ZsXses="
   },
   "ktnef": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/ktnef-25.12.0.tar.xz",
-    "hash": "sha256-y/f92975QpZaT9mUHc2X0hEAK0YS8NcLZz9D4DQ8sPA="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/ktnef-25.12.1.tar.xz",
+    "hash": "sha256-ihbRA+Cj1BOTRFBzGcsi0xu3sfBHHdc5QnGLLOBFylU="
   },
   "ktorrent": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/ktorrent-25.12.0.tar.xz",
-    "hash": "sha256-w9O03t4XwCwBloaBVAQzGeYksPM83O2V9s17wJt9dOM="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/ktorrent-25.12.1.tar.xz",
+    "hash": "sha256-mTaocMTYxDVniWEKcE1dHPLlhObB1jdv9XDcvuOCsFA="
   },
   "ktouch": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/ktouch-25.12.0.tar.xz",
-    "hash": "sha256-wz/NiA5wtQP31aSgy2ugHDIY2bPPjAIxUFYC8nKm9K0="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/ktouch-25.12.1.tar.xz",
+    "hash": "sha256-W1su4RzTkDMwLPxH7qCG+IFFF5Go4/qKVTidc6HG6Uo="
   },
   "ktrip": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/ktrip-25.12.0.tar.xz",
-    "hash": "sha256-M7X46XhVV3tlTLfMdV4u3b9TTOApDWglguKUhpLWC30="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/ktrip-25.12.1.tar.xz",
+    "hash": "sha256-cNTIy/0S21qKLnln+wU1nYCXIcXvOgbDbQ575XpGulg="
   },
   "ktuberling": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/ktuberling-25.12.0.tar.xz",
-    "hash": "sha256-7pbaNLUz674MH0aU+jXBP4WSiAiXeOerSVQKtyBhN6g="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/ktuberling-25.12.1.tar.xz",
+    "hash": "sha256-ZBq3/ozDXa3PpyMAcDyOQdy5ka9npvEEuoSIeTXKgkQ="
   },
   "kturtle": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kturtle-25.12.0.tar.xz",
-    "hash": "sha256-wZYktzqGQR7r4C3haKYRPlbOniQd65XoInLpoBOurZ4="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kturtle-25.12.1.tar.xz",
+    "hash": "sha256-pz+It4x/LKkPw7V4eGqB2z+JUdurrXpVph7eIxQbNG4="
   },
   "kubrick": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kubrick-25.12.0.tar.xz",
-    "hash": "sha256-fg0UyulR2FqIFgFd3txzQeKRxxXBuhWPIx1siYhGWgs="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kubrick-25.12.1.tar.xz",
+    "hash": "sha256-KjXenan6crlYlB3fPpKqBkugJ2KHnz0HOKVY/3tXDQQ="
   },
   "kunifiedpush": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kunifiedpush-25.12.0.tar.xz",
-    "hash": "sha256-N1kdHdEpFnjg00Rw7Pp/bPGIo3I6sNsRcELRHUO2D/4="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kunifiedpush-25.12.1.tar.xz",
+    "hash": "sha256-aN55TjwSB0ajaXVE95A5qDUjAveURRPJkbjjIGNlYIc="
   },
   "kwalletmanager": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kwalletmanager-25.12.0.tar.xz",
-    "hash": "sha256-X2Uv6WJTnYkd25zD6qh+CsnME0CNl2WG4zkc+DHEnXg="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kwalletmanager-25.12.1.tar.xz",
+    "hash": "sha256-P6aZx0Mp+DMD9wbD2NDh3Wf4cYM2fWqASyqPDt2BNro="
   },
   "kwave": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kwave-25.12.0.tar.xz",
-    "hash": "sha256-xlu8gj+UMkntBd7Xvltit/daa89pcin3MzMt4Px8f6g="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kwave-25.12.1.tar.xz",
+    "hash": "sha256-0O0NNjZJQzm+ay6fSkbWYaYXy0EDKY8i6xO/NySZLXI="
   },
   "kweather": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kweather-25.12.0.tar.xz",
-    "hash": "sha256-5jO6SCr97Yuj6wD625DrTQY0LeOLm/KxZvWnV4EfSbE="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kweather-25.12.1.tar.xz",
+    "hash": "sha256-HAOXaSkGGZbVTaxTRtB3SswoVicXPhDgqAxqeO1S5pc="
   },
   "kweathercore": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kweathercore-25.12.0.tar.xz",
-    "hash": "sha256-LDDxTJcPeVSezbeYvMGVIhxzxBkjoQRMeK1ttdLIgBI="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kweathercore-25.12.1.tar.xz",
+    "hash": "sha256-BxxWejP018GEmrA892LSleofiyJ1UDapFXFa0BNQiQc="
   },
   "kwordquiz": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/kwordquiz-25.12.0.tar.xz",
-    "hash": "sha256-UjAt4NlTXAPiWXj0YYF/1V65W0yApj+7DLIIHr5tESg="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/kwordquiz-25.12.1.tar.xz",
+    "hash": "sha256-NqK54I3YXYAZaKu9Dq4oan7AsJT2xQG1iXfknaMRZxI="
   },
   "libgravatar": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/libgravatar-25.12.0.tar.xz",
-    "hash": "sha256-5EtXOj3iXMWcx+FH6FeZOa73LEV74uPkrUwW09n0r34="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/libgravatar-25.12.1.tar.xz",
+    "hash": "sha256-7r0Kx66kirX1H0iJ+315NM+K9UX42IYe01njSx3wmtI="
   },
   "libkcddb": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/libkcddb-25.12.0.tar.xz",
-    "hash": "sha256-ffJehHxE8IqwmYXMsJdfKTMux7FgSbVppy4k4ZNKEZs="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/libkcddb-25.12.1.tar.xz",
+    "hash": "sha256-YJsCnKEQQtVG+KgUQGu+hX94EYJLoiGUjietELcmpFE="
   },
   "libkcompactdisc": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/libkcompactdisc-25.12.0.tar.xz",
-    "hash": "sha256-105+BD4Xy9k7tdX+Nazjb/pJbiBZPZcvrpMQp7+XdWE="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/libkcompactdisc-25.12.1.tar.xz",
+    "hash": "sha256-TwtAmi+zMuapSlkEZffBeCiD0u12B4ElxzSxzAfxM8w="
   },
   "libkdcraw": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/libkdcraw-25.12.0.tar.xz",
-    "hash": "sha256-UVZAGll4QxOmYO7A3FUzJ8Ie8K8Cj8MUUlkm0Sr4T9Q="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/libkdcraw-25.12.1.tar.xz",
+    "hash": "sha256-/Ep0YSZah2aAERtr4dkUfrYpcelzcHj3V8DmmSx8SFc="
   },
   "libkdegames": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/libkdegames-25.12.0.tar.xz",
-    "hash": "sha256-Goj5mjoHo3RcGng8MC1UYc04wdp4Le4eGjZcRbdQBvE="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/libkdegames-25.12.1.tar.xz",
+    "hash": "sha256-aSkMojzvhTdH/6W3Z6oF/AOX6MMUZKJYKDkKFusKgoc="
   },
   "libkdepim": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/libkdepim-25.12.0.tar.xz",
-    "hash": "sha256-HApcy/vfS+Uzvx5S/hemNNc2aH4qlJqxH+mh+b0qjbw="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/libkdepim-25.12.1.tar.xz",
+    "hash": "sha256-b825Vw3MMHbjay8rNrrGvwQEvQ1QCp7EGA/i7xdGGQQ="
   },
   "libkeduvocdocument": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/libkeduvocdocument-25.12.0.tar.xz",
-    "hash": "sha256-YVmOx6PKCCZT+wlyVgc4mhCJHYBO5kGJ08max9AvrnA="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/libkeduvocdocument-25.12.1.tar.xz",
+    "hash": "sha256-t4EDiXCc88qzah9P0bJVWBhEzibMlIfL/JVqaOYRQ+I="
   },
   "libkexiv2": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/libkexiv2-25.12.0.tar.xz",
-    "hash": "sha256-HesPpvJwtYiqPd2UbEKwCpdPedL8B58RJczI/w6ZuZY="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/libkexiv2-25.12.1.tar.xz",
+    "hash": "sha256-xb1byJT8eHimESutGceNCXihhxUb+1rDlQWMozCQ5lA="
   },
   "libkgapi": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/libkgapi-25.12.0.tar.xz",
-    "hash": "sha256-KJ3JHa/+AusaUk1sgo/0upc8zWHRYQgF1zhtmdm0pL4="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/libkgapi-25.12.1.tar.xz",
+    "hash": "sha256-/myDx5/c/MBUqsI6rIdkIsZdEHGIRof/O0Pmi7E2at4="
   },
   "libkleo": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/libkleo-25.12.0.tar.xz",
-    "hash": "sha256-/7qb1WPtI7rdxiR0dgr6JiogEGTOH1FMHyaRA/E1qtk="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/libkleo-25.12.1.tar.xz",
+    "hash": "sha256-q5r7w/MR0QAYFdugPW1g7NqOYhnG5DiZ/DpaxO7JQy0="
   },
   "libkmahjongg": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/libkmahjongg-25.12.0.tar.xz",
-    "hash": "sha256-fbBVPEc5BRWrk2nEKhV/IlHD9mUj1y+WVinp9cO528c="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/libkmahjongg-25.12.1.tar.xz",
+    "hash": "sha256-bn8w1CU5Xr68+ed0VL58hL4SyTYjhmZEOD4c2X9KU4g="
   },
   "libkomparediff2": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/libkomparediff2-25.12.0.tar.xz",
-    "hash": "sha256-k/pswsXsX+DFpOIiL1djWxj9w1meoiI1u7EMe4zqoHk="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/libkomparediff2-25.12.1.tar.xz",
+    "hash": "sha256-5zFqyoPxocBiEEz3kggNB4CEHRe9+I6o/LFpaRADAII="
   },
   "libksane": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/libksane-25.12.0.tar.xz",
-    "hash": "sha256-tP3kxqkVFnntUuTVcu1miN1LSJqiojU02PEyz73Tq5A="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/libksane-25.12.1.tar.xz",
+    "hash": "sha256-5IXk4YaG9FB1pQtivtyr4SR7rYIi3crhe0mIFvqtya0="
   },
   "libksieve": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/libksieve-25.12.0.tar.xz",
-    "hash": "sha256-vl7+L+rSoPJ6I74/R8qGwKjpC1TElt9toCYBP9grhCE="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/libksieve-25.12.1.tar.xz",
+    "hash": "sha256-yNpo9q6O9sc4/5il2HA13euRnI2MqnuNNBNtlxnNSVQ="
   },
   "libktorrent": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/libktorrent-25.12.0.tar.xz",
-    "hash": "sha256-+1lz0jE5LCcRhlndRG+roSPJnNbHfCfettqW7w44MEw="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/libktorrent-25.12.1.tar.xz",
+    "hash": "sha256-JqObLnpQJaB9sIwoY4ORqL1MM2C7SlckGVuH2Fburt4="
   },
   "lokalize": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/lokalize-25.12.0.tar.xz",
-    "hash": "sha256-56XfxtrcEhfj1/kmzh5rLsNBlap7z5+vSTqoB/aw6i4="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/lokalize-25.12.1.tar.xz",
+    "hash": "sha256-XUUh3KFEIna3gmGzydgiRdYYQLDCC9rB44lt21+o+s0="
   },
   "lskat": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/lskat-25.12.0.tar.xz",
-    "hash": "sha256-Mva6n3swC5c/pRqK+jxVFvSJ8ns+u/P/jbbQwbJkKAA="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/lskat-25.12.1.tar.xz",
+    "hash": "sha256-T0E2nMs0RQXZ8jWydTny5iTc8GX5VSFU2/GEqdBuwYs="
   },
   "mailcommon": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/mailcommon-25.12.0.tar.xz",
-    "hash": "sha256-GIMa1akrLIcFhz1Hdq1GDTs4y85gD25g/rYJO+Sx1lI="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/mailcommon-25.12.1.tar.xz",
+    "hash": "sha256-i2c53PdzUZm0eC3RD2xq6Dd0o4M82oawrnpMt95PINg="
   },
   "mailimporter": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/mailimporter-25.12.0.tar.xz",
-    "hash": "sha256-tmmsiTFdr8H0Lrl4pkNmxPdRYl8zuo6yqqiB+PJmShU="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/mailimporter-25.12.1.tar.xz",
+    "hash": "sha256-iKFCkVDW64Eedw1Z0k0YrUPHQjmzpN0OJwcRob3X4gY="
   },
   "marble": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/marble-25.12.0.tar.xz",
-    "hash": "sha256-rim9mbCe7zUHn/bFj180wb6/i3cIvLeOtnBAlQyq3Hs="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/marble-25.12.1.tar.xz",
+    "hash": "sha256-CcKoRZZAs7EU6kDYGbxhsAUc+YJXL2GusxwEGQ9Ihxc="
   },
   "markdownpart": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/markdownpart-25.12.0.tar.xz",
-    "hash": "sha256-riIRwD/muwq6Vw6QUXV9PYuxOdIRwxU/yc4R3hIEKeg="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/markdownpart-25.12.1.tar.xz",
+    "hash": "sha256-bRsB4Q9I8I1qP3N0bhoyhlKBeaRVccrKD49QLio36No="
   },
   "massif-visualizer": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/massif-visualizer-25.12.0.tar.xz",
-    "hash": "sha256-8GdN8bd+SwyPeMBtLux8OrfvSsRP1zPVwQFWGoFvYGg="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/massif-visualizer-25.12.1.tar.xz",
+    "hash": "sha256-RqW2J2U4VsZUmg1Y3JHucqwI1RxShviJKmTkubDQbhA="
   },
   "mbox-importer": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/mbox-importer-25.12.0.tar.xz",
-    "hash": "sha256-LyBqLejhqXO4V4KTSWMGU5IzEdhp9kXhtQij1vxkdRk="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/mbox-importer-25.12.1.tar.xz",
+    "hash": "sha256-oLM+6saJaseZcx2muyuUl0G1z7yrXj/stGnq+bwnVq8="
   },
   "merkuro": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/merkuro-25.12.0.tar.xz",
-    "hash": "sha256-WVSX3BGr4vxQ98NJVD9YhtxxdnU4pk9JALLov2N5LAg="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/merkuro-25.12.1.tar.xz",
+    "hash": "sha256-yCSNploSOD4AmPOx0Yy2/5lOjgufwR/CQZ/3INlkTGA="
   },
   "messagelib": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/messagelib-25.12.0.tar.xz",
-    "hash": "sha256-mku/7JeHAID1K6nQt89N9o4/tC8Xk1Hgr5QK1mxzz3w="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/messagelib-25.12.1.tar.xz",
+    "hash": "sha256-xwKj7arqdZtDOcZYTm1tdPc0VoD+2CawePURJx1AhP8="
   },
   "mimetreeparser": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/mimetreeparser-25.12.0.tar.xz",
-    "hash": "sha256-Y2YjZ4QuJbjhPHUj0FQoR6HP+zbHIHK/47KULszdeEE="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/mimetreeparser-25.12.1.tar.xz",
+    "hash": "sha256-IAq+fPx1DC4NY3pTlHtiPTIkYEcFaPeI+NwL//3IMe0="
   },
   "minuet": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/minuet-25.12.0.tar.xz",
-    "hash": "sha256-nywTq0fYgZOOJO8UuvxxXoISGsFkRyj5EHlj0OtXizw="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/minuet-25.12.1.tar.xz",
+    "hash": "sha256-1W77lkvx9MS7htNygcMtD25DRTYqR7YRGW41/odBONE="
   },
   "neochat": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/neochat-25.12.0.tar.xz",
-    "hash": "sha256-pS0SAtU9obupnVa30EhjjkDoFnXPdzdZGp2k2n4n/vw="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/neochat-25.12.1.tar.xz",
+    "hash": "sha256-BpwcH9At5F1wXKYknVFT8ETIxCZ7NaZNW2kMDyUnRaI="
   },
   "okular": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/okular-25.12.0.tar.xz",
-    "hash": "sha256-zwWlFbunjuXn+1qgnmesQv55bz9kWkNTxrblVeYchJA="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/okular-25.12.1.tar.xz",
+    "hash": "sha256-mJBExkSJ8DSVhOVKPfISmE6juLEwuOLfeihd+ksW5us="
   },
   "palapeli": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/palapeli-25.12.0.tar.xz",
-    "hash": "sha256-SF0B5gCYqshClw/eLR8S8P+B1kYPO4rFhs2ji134VnU="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/palapeli-25.12.1.tar.xz",
+    "hash": "sha256-dvT/K8vc6idvoIrWNL7CLSYZ8OgltNI+aSVQMIUPx48="
   },
   "parley": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/parley-25.12.0.tar.xz",
-    "hash": "sha256-KcW/Bq0GSmwjd3haeRhWf7kLh9ugzUJ5d9/yekcfO94="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/parley-25.12.1.tar.xz",
+    "hash": "sha256-jHluORnK5cx+lNY7eBG8FtfW2le/cIZoXNp4JGmKrT0="
   },
   "partitionmanager": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/partitionmanager-25.12.0.tar.xz",
-    "hash": "sha256-OuYDBPc4MHE0illufysAKWNb9WhlT1duE/vKAlaVovo="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/partitionmanager-25.12.1.tar.xz",
+    "hash": "sha256-+eum4SSpKM/PnuZYhlCCgYvikQU6uB0bpufAifLFluQ="
   },
   "picmi": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/picmi-25.12.0.tar.xz",
-    "hash": "sha256-6SIgMwsJyjyZt8qlZJRi4vhh5jTS4FbT5NlR3eAh1xg="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/picmi-25.12.1.tar.xz",
+    "hash": "sha256-HMIYKSuYH7vhHYP9UlQ+R0OncxsoYTkvBaYOrkHn6+Q="
   },
   "pim-data-exporter": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/pim-data-exporter-25.12.0.tar.xz",
-    "hash": "sha256-So83Fpc35yrHyXim43JZhrbbGOffps1HeLoxey48bBQ="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/pim-data-exporter-25.12.1.tar.xz",
+    "hash": "sha256-0Kj8TCEnru6rue4sWSkPODx7McrxLeyZfWKqusq4OPs="
   },
   "pim-sieve-editor": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/pim-sieve-editor-25.12.0.tar.xz",
-    "hash": "sha256-P+vvIebqSetFx9o4kS4RnhGxIHJsIaF5Oudl+/Cajqc="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/pim-sieve-editor-25.12.1.tar.xz",
+    "hash": "sha256-B+PHXmdKYBx3F3eDZN3WgGxHvvArnQIPn2bU0QGRB30="
   },
   "pimcommon": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/pimcommon-25.12.0.tar.xz",
-    "hash": "sha256-EeD66gk6hjS7zK14jjHbvvrwKHUeXRMThO9IDN8LC7I="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/pimcommon-25.12.1.tar.xz",
+    "hash": "sha256-QgfsOoRWmdRSeYyr7ZRmMefB7Uqfl9COOOx/Hzv2NRk="
   },
   "plasmatube": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/plasmatube-25.12.0.tar.xz",
-    "hash": "sha256-SaFfmzhASozSSwOyIAEXopg+RPgww4U9v6jjr6QP0rI="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/plasmatube-25.12.1.tar.xz",
+    "hash": "sha256-2emYAgZm2BpVIdnBI0lHXUQHQpq+muN//Tc9AHXEUxM="
   },
   "poxml": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/poxml-25.12.0.tar.xz",
-    "hash": "sha256-7xSZAE4h2Fm9ZS7gn/ElemC6ZHjvq2oO2FLbtKIXyMw="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/poxml-25.12.1.tar.xz",
+    "hash": "sha256-gt84JAnxWo0Cm/dn7kAjUJUjXWcq+2/VQ3YQ36ccWVY="
   },
   "qmlkonsole": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/qmlkonsole-25.12.0.tar.xz",
-    "hash": "sha256-lsFvEUsPmJUX6nP7NWpV8IO8nzMcTthzTIaoRvSlucI="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/qmlkonsole-25.12.1.tar.xz",
+    "hash": "sha256-97EB27qvrKNaJBTd52KiwOdAjhiZcpseicqVGUdefws="
   },
   "qrca": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/qrca-25.12.0.tar.xz",
-    "hash": "sha256-X0UjexAV9NISxs1MCza2W6GvKk7cmwk4yBdSvu14e8M="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/qrca-25.12.1.tar.xz",
+    "hash": "sha256-87CkCXGxzlsi/nAFKObSA6ZAPhMEg7xrdy6W3Dap0o8="
   },
   "rocs": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/rocs-25.12.0.tar.xz",
-    "hash": "sha256-Ym1haoir3En9Eg0xs4kWeAp6ub1Q36DKuQrbexTMf4c="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/rocs-25.12.1.tar.xz",
+    "hash": "sha256-lWS8vjihQ6WRy+YUi0fxJh6FCDgnGsEevEq0Uw5cRB4="
   },
   "signon-kwallet-extension": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/signon-kwallet-extension-25.12.0.tar.xz",
-    "hash": "sha256-MMGHVBeGa27jz8sgh9odafybAxbvmAVyhwy3wtF6tx4="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/signon-kwallet-extension-25.12.1.tar.xz",
+    "hash": "sha256-J4D3yZ+da6SUrWlIjB+FDN+yt9JF+jr6EYc2eA5CA8w="
   },
   "skanlite": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/skanlite-25.12.0.tar.xz",
-    "hash": "sha256-UlKHu5A4aL51uWMLNMEa5f1s4FvhP8YW2jAxXlINRs0="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/skanlite-25.12.1.tar.xz",
+    "hash": "sha256-ziRoBtiabQucppVa4uX4IPOSaMon0l07NIo1VFQcuZk="
   },
   "skanpage": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/skanpage-25.12.0.tar.xz",
-    "hash": "sha256-IwQuJ92shpEq4vCn8gCM4IdVOQz4QEsSyC1ejwJo7Ik="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/skanpage-25.12.1.tar.xz",
+    "hash": "sha256-hn54OPtd6ew76qaToLjcaFkIIX4N1WKZTvP6aSr/ySw="
   },
   "skladnik": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/skladnik-25.12.0.tar.xz",
-    "hash": "sha256-aujdElYk1uS6yGZrIAJ78Rh5sh+m24TEUfz9cAJbx0M="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/skladnik-25.12.1.tar.xz",
+    "hash": "sha256-mexX10A4lwPM3yNKSk6Rw7BmCFalfpTsmoaRCzsGfwA="
   },
   "step": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/step-25.12.0.tar.xz",
-    "hash": "sha256-yAxU2LbWHhpwtjEkHMQKymk2jQyV5AQI/DNCo5zLCyM="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/step-25.12.1.tar.xz",
+    "hash": "sha256-3MRSGLhZyRX9erKz3MopmZdFO+xpoa7lQ1AGX8VknsM="
   },
   "svgpart": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/svgpart-25.12.0.tar.xz",
-    "hash": "sha256-ifp+VexoAURe0iAFL34cRkdNvSk79VRyi4mP6FTqOjg="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/svgpart-25.12.1.tar.xz",
+    "hash": "sha256-8tbM1pRNPHxGxE5mE8xhvUT8h2S90FUQ782/TFoFDNM="
   },
   "sweeper": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/sweeper-25.12.0.tar.xz",
-    "hash": "sha256-4HIhmnX71iK3O15nBvgqUjPrlsald2N+xupAms7ieW8="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/sweeper-25.12.1.tar.xz",
+    "hash": "sha256-BPKKVzYQypEAElhs6ZGkkO+7yyq+2iwQRzQE7WC3fa4="
   },
   "telly-skout": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/telly-skout-25.12.0.tar.xz",
-    "hash": "sha256-QYvME03/D4OENlqVPSEI4381Ssr1mN/XpS4ptP2gT04="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/telly-skout-25.12.1.tar.xz",
+    "hash": "sha256-ARlWYsMCXXLOh5mhphQs73+IV7vO4GO/AOTDkFrMtwU="
   },
   "tokodon": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/tokodon-25.12.0.tar.xz",
-    "hash": "sha256-ciPNOVfoR1Xw+3OHFRDAg0VLwElSL7rMiFDWG711XG8="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/tokodon-25.12.1.tar.xz",
+    "hash": "sha256-sCya0Dy6+cKoS4HWj7BlGmWdJpwlnlJ7ctgLAaqVwTc="
   },
   "umbrello": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/umbrello-25.12.0.tar.xz",
-    "hash": "sha256-G2Jk3qLJKuRCDDhWfUegufDGFj6n7/Zvg1T50Zgnk/c="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/umbrello-25.12.1.tar.xz",
+    "hash": "sha256-ExRsp9UQKRlrX/cGo3GDgV7J7vWweTjdEnxJiCT7JAg="
   },
   "yakuake": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/yakuake-25.12.0.tar.xz",
-    "hash": "sha256-Wj+IVOdAlLFhzR1ih0WxdUW1qcQcst/hHHROUkv7PJ4="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/yakuake-25.12.1.tar.xz",
+    "hash": "sha256-wfwFtKpO5+uJa6YDKoqqe/Hx2MotxQSO2b+WR10TUio="
   },
   "zanshin": {
-    "version": "25.12.0",
-    "url": "mirror://kde/stable/release-service/25.12.0/src/zanshin-25.12.0.tar.xz",
-    "hash": "sha256-1Hn+ZRqMs2PCopa6hdGLu31AnGjPPTiQry0p/9KlW/E="
+    "version": "25.12.1",
+    "url": "mirror://kde/stable/release-service/25.12.1/src/zanshin-25.12.1.tar.xz",
+    "hash": "sha256-yrZz4SHKrLqp21ID3DB/sTdpbU/2FZaLfuzSFGzvns0="
   }
 }
\ No newline at end of file
