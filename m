From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages: Plasma 6.7.4 -> 6.7.5
Date: Tue, 08 Sep 2026 17:57:53 +0000
Message-ID: <561347.patch.91ac71a6ddb8@nixpkgs.nixlore.dev>
In-Reply-To: <561347@nixpkgs.nixlore.dev>
References: <561347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561347/commits/91ac71a6ddb813917c9f896bf1869d6e8063bbf5
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json       | 450 +++++++++----------
 pkgs/kde/plasma/kdeplasma-addons/default.nix |   2 +-
 pkgs/kde/plasma/kwin/default.nix             |   8 -
 3 files changed, 226 insertions(+), 234 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index 5bfd0cf29b94..9c67f3ccf25d 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,377 +1,377 @@
 {
   "aurorae": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/aurorae-6.7.4.tar.xz",
-    "hash": "sha256-sc7qGW/JWtsUGRfiMPsmCZINQgqdskUeuKaQObTJZiM="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/aurorae-6.7.5.tar.xz",
+    "hash": "sha256-fkMF1OKGmAJPzXl1VMythL/U7U5b3LD0K12nf6skRBY="
   },
   "bluedevil": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/bluedevil-6.7.4.tar.xz",
-    "hash": "sha256-iju30wBbCgGvFxvbQb7OzVhI3nXEpNaNOZpJxRd5FlI="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/bluedevil-6.7.5.tar.xz",
+    "hash": "sha256-H2wLATJ7S14t3PEf2OSz5mukksnGbGGpXU3f0liFDV8="
   },
   "breeze": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/breeze-6.7.4.tar.xz",
-    "hash": "sha256-MdyI+SSl9cl58JJ1zMiXywABvaRWBFYcjxjrNbLji1o="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/breeze-6.7.5.tar.xz",
+    "hash": "sha256-qgXAwxyFLtWxNzJ+d5j9djpUxkOHXV2AcGJUdeCvaXY="
   },
   "breeze-grub": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/breeze-grub-6.7.4.tar.xz",
-    "hash": "sha256-pXHRV9JCtxVg9Gww/Abkud4DBlCAyvCXTaJLAOgtBag="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/breeze-grub-6.7.5.tar.xz",
+    "hash": "sha256-vRRxauUtlG43gzs6AtJZ9SaGg6+DgsISMMHOfXZ/Ayo="
   },
   "breeze-gtk": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/breeze-gtk-6.7.4.tar.xz",
-    "hash": "sha256-8w/FrmCAA3rY5ALlkIf3aqUnCuvH+g1dG7dECrq0ss4="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/breeze-gtk-6.7.5.tar.xz",
+    "hash": "sha256-Tg6ROwUV3nVJIVXQKMCGxKUio/aOu29PqxD4vGRs1Rg="
   },
   "breeze-plymouth": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/breeze-plymouth-6.7.4.tar.xz",
-    "hash": "sha256-L95FqWz+HXMKTpncyJFWcZdTLSGE7ILHGNOIksc5tqw="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/breeze-plymouth-6.7.5.tar.xz",
+    "hash": "sha256-nLBe9P7VrBm8NfXEsY7EJeSZ+uR9UtNEgh+/OEdMRKA="
   },
   "discover": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/discover-6.7.4.tar.xz",
-    "hash": "sha256-+LgJyaqiXB1jawvfFE2Ho+5lnV2A8mlh0xFqYn/vhZ0="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/discover-6.7.5.tar.xz",
+    "hash": "sha256-6YMP/+vFTHgdywdttKuUYu4n3df9N2lAOiEXQ2NuH2c="
   },
   "drkonqi": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/drkonqi-6.7.4.tar.xz",
-    "hash": "sha256-x/lAK3oy4HeyPTTQg5Jrx6ePGLkxhFEN7z/MMlMtaVk="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/drkonqi-6.7.5.tar.xz",
+    "hash": "sha256-nQK5vYU0rJjbt3pzJIESZU4t7jqxzzzFnmm6eAJ6tCM="
   },
   "flatpak-kcm": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/flatpak-kcm-6.7.4.tar.xz",
-    "hash": "sha256-ETO0Dk1/rSNJqEteDxKsqqIqCUD6T8FQDix5SCU14hk="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/flatpak-kcm-6.7.5.tar.xz",
+    "hash": "sha256-rPJdTH7tQeDQupyJfm2uCBuQIfm8t148pTLvVAb/oK0="
   },
   "kactivitymanagerd": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/kactivitymanagerd-6.7.4.tar.xz",
-    "hash": "sha256-sunCU33cwkN3TUE1VCgzUWfCu46fxIFDxORnUoU2yH8="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/kactivitymanagerd-6.7.5.tar.xz",
+    "hash": "sha256-blSbDazSh5cVNpbk7if44ZrubzcR+U7jebj66Oz9k3o="
   },
   "kde-cli-tools": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/kde-cli-tools-6.7.4.tar.xz",
-    "hash": "sha256-m5NzDL6p7s0rF8hGA8FJbRjQh0nShh+Hp1UvRj167LA="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/kde-cli-tools-6.7.5.tar.xz",
+    "hash": "sha256-GPPEIbMFADyvc/np++wJ+/MPRy2+gf7DKARsyniDox0="
   },
   "kde-gtk-config": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/kde-gtk-config-6.7.4.tar.xz",
-    "hash": "sha256-Uuqx6fceCpLVQu4cxlWJXtS5manjlNRo9O8sg48Mc5s="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/kde-gtk-config-6.7.5.tar.xz",
+    "hash": "sha256-ZZD++tKeN759Ue2J6duvZ4hK4KP+0U+NWKwTUsDAUD0="
   },
   "kdecoration": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/kdecoration-6.7.4.tar.xz",
-    "hash": "sha256-rzZrq6hpThYiaESpS0dypjp+jY1D5MGVAhXrFjtMpZA="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/kdecoration-6.7.5.tar.xz",
+    "hash": "sha256-f/H+KFTKCKIaG6R/GwyX0S6iTx22GGMTGcukAjylPYY="
   },
   "kdeplasma-addons": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/kdeplasma-addons-6.7.4.tar.xz",
-    "hash": "sha256-UJjCi35ODByTINsowud48+zVxi1lXJWYOZP2YAOYDsE="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/kdeplasma-addons-6.7.5.tar.xz",
+    "hash": "sha256-G8HIYUh3M/SURpXVCcgfGbkKTYDFglzG32M7AxPj6Mw="
   },
   "kgamma": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/kgamma-6.7.4.tar.xz",
-    "hash": "sha256-sI0uunFIZ3mA07YHskD/xwte0K4USUVykL5eWxGz2IY="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/kgamma-6.7.5.tar.xz",
+    "hash": "sha256-tFrWYIaTA0BGtlv2ijhD85T3je8CxvBZvGnF3gfKzlc="
   },
   "kglobalacceld": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/kglobalacceld-6.7.4.tar.xz",
-    "hash": "sha256-U4+IPnsEOX0MWxdW51ARcCL+agOkO6iQ9l1i4s9F54M="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/kglobalacceld-6.7.5.tar.xz",
+    "hash": "sha256-g+mk4ibmlf4VRM+hmpZZxfEAC+RsZp/jqeKZApxsKr8="
   },
   "kinfocenter": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/kinfocenter-6.7.4.tar.xz",
-    "hash": "sha256-uC9/rmlBq54DJ6BXmtpRsSrTxaT6X82CcscK6gmh/yM="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/kinfocenter-6.7.5.tar.xz",
+    "hash": "sha256-4660tvcjf93/Tmj019cVdyzEe9CsN2/r4krj1xdoBBY="
   },
   "kmenuedit": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/kmenuedit-6.7.4.tar.xz",
-    "hash": "sha256-vI2u1chZkE5YDKhBW4iDb83hmJV/pnK1so3kAXOYsMM="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/kmenuedit-6.7.5.tar.xz",
+    "hash": "sha256-LZgBt/iZiARkcsKzI4XYSKCpgJX7F41Y1uO1CQztm4s="
   },
   "knighttime": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/knighttime-6.7.4.tar.xz",
-    "hash": "sha256-3zZ0iPCHiXFWUj6pjNI5KXZC3hDl4FO45yVelOeTXt4="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/knighttime-6.7.5.tar.xz",
+    "hash": "sha256-XLI+c25L5JUuY8hVz7RYUOEIXWUOZ7fK48v5chkhy58="
   },
   "kpipewire": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/kpipewire-6.7.4.tar.xz",
-    "hash": "sha256-ICCmqUu3cm7GgATHlGrX9u1FDc7o9Oi3EMNoB1Wvsas="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/kpipewire-6.7.5.tar.xz",
+    "hash": "sha256-IK852UUNSVRoxWpQkwgQ2CE398zTpxBZLgK29iB1j1U="
   },
   "krdp": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/krdp-6.7.4.tar.xz",
-    "hash": "sha256-3ZUokr+v0GKB/Z/SOftfO1gH8/NGvkVlVAYRg4gav4s="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/krdp-6.7.5.tar.xz",
+    "hash": "sha256-SD+x2f/WlU57EqpDIXY6MXJuXA2qwQ4TXNE6UDztUzA="
   },
   "kscreen": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/kscreen-6.7.4.tar.xz",
-    "hash": "sha256-iRjJcK42PHwbjbdrIdyWkWK19BNT/Yi96GZ7RlNuuKY="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/kscreen-6.7.5.tar.xz",
+    "hash": "sha256-oXQiEKDPTqdpWfcIxVGAslc2SOnNNctOOPNJ/laUyd8="
   },
   "kscreenlocker": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/kscreenlocker-6.7.4.tar.xz",
-    "hash": "sha256-+c1SXVAfCJMfLAtNCPU4RYiWe8ifrGLjntSuLaKSWjk="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/kscreenlocker-6.7.5.tar.xz",
+    "hash": "sha256-bEHOLLedK4XU++WjphwJ5Axw5ahprm8DUsfhyztEYGs="
   },
   "ksshaskpass": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/ksshaskpass-6.7.4.tar.xz",
-    "hash": "sha256-04QwYVhPJSaXcbLPcrpKkw9rIePaaXsO+dVpqZ6ZXGc="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/ksshaskpass-6.7.5.tar.xz",
+    "hash": "sha256-3rVpi1aCvBXSJEbbnPhkGFfQvXeF4UW3tukkemjTX9I="
   },
   "ksystemstats": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/ksystemstats-6.7.4.tar.xz",
-    "hash": "sha256-kZ8kNv+NqP9up9LAB72va82KLwltBUS6RQEk/6xW3JQ="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/ksystemstats-6.7.5.tar.xz",
+    "hash": "sha256-J8+5oYkkS4l64j86hoHnxLRcxn7Cf6/4lheD7c4W8fw="
   },
   "kwallet-pam": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/kwallet-pam-6.7.4.tar.xz",
-    "hash": "sha256-JEMO9b74t8Brj2dwBYr6q4+7wWY5JTVAi04dnpmhypw="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/kwallet-pam-6.7.5.tar.xz",
+    "hash": "sha256-1x9ZRe8whvVvUvUxUIwqs2MHj7vVrkCEvTZHBJ5u6U8="
   },
   "kwayland": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/kwayland-6.7.4.tar.xz",
-    "hash": "sha256-LLOtJgoPwHUzseDp4pTaLsm+gwlakBFA6fqxb6F6VQ0="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/kwayland-6.7.5.tar.xz",
+    "hash": "sha256-jUyDUkkZ3Ie13sVG0PsUxZHAOVeIjLeyQKSp0bvcgmk="
   },
   "kwayland-integration": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/kwayland-integration-6.7.4.tar.xz",
-    "hash": "sha256-gfDmUnFkjGEsaJmn0tOg0Xt3iW3glpNODnk7EzdUYoI="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/kwayland-integration-6.7.5.tar.xz",
+    "hash": "sha256-M7SGLZgo5pKO8Z4GFermKVTsb5p8SCyujtT6hMucvgA="
   },
   "kwin": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/kwin-6.7.4.tar.xz",
-    "hash": "sha256-23p9unGqyh5SGHM7gPkKmY2E4qs25NYtDj6gA3bFgC0="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/kwin-6.7.5.tar.xz",
+    "hash": "sha256-a6qRC3Mtk8SMkPnBzGhcyT0LjeDN8TjCQZLARbw6SOI="
   },
   "kwin-x11": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/kwin-x11-6.7.4.tar.xz",
-    "hash": "sha256-LEcewHZTK2V6EBdho1Ba5FIayj2QyG14PIE/QmIqHi4="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/kwin-x11-6.7.5.tar.xz",
+    "hash": "sha256-mVI2uQ4+kmJqSZHc6kfJ/Pqb8WP98B8qvgDkZ/yfIpE="
   },
   "kwrited": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/kwrited-6.7.4.tar.xz",
-    "hash": "sha256-5Va7aqCWzMFGxM3fjB6j+Z12woP5nx1h1J1OwrDp6rY="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/kwrited-6.7.5.tar.xz",
+    "hash": "sha256-+KqQVzTQzN55aITPywazYITkQfsZnqWqsrySz6TAUG0="
   },
   "layer-shell-qt": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/layer-shell-qt-6.7.4.tar.xz",
-    "hash": "sha256-alsGRhlznG9KLecMVqv7rfwzTctiYVKh6BiKgHyoZWc="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/layer-shell-qt-6.7.5.tar.xz",
+    "hash": "sha256-zNz+xwgcqVb3pSyRE6TfOiJldb++mLVqKppNfX4Z6PA="
   },
   "libkscreen": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/libkscreen-6.7.4.tar.xz",
-    "hash": "sha256-9Av72DFHp8f/OH/+UFPMLqAAvbIVVaCz0G2jxZ17SXc="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/libkscreen-6.7.5.tar.xz",
+    "hash": "sha256-3zF+A6z638vGiYG3gTF1AQP6301cXfY2jJ6R5phnchk="
   },
   "libksysguard": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/libksysguard-6.7.4.tar.xz",
-    "hash": "sha256-OIL+c1oAET1vx1TV1CVwO6tCtru/8WeI6VrbTvEbsEw="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/libksysguard-6.7.5.tar.xz",
+    "hash": "sha256-kGm88/5OSR6ndNDXDrF/mbVnKZhxBFo4VD/KvNtW38Q="
   },
   "libplasma": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/libplasma-6.7.4.tar.xz",
-    "hash": "sha256-jxh4UOoM1G5UWzN4dhn6KPaCOI5Lgo0JCgaSh0p8mVU="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/libplasma-6.7.5.tar.xz",
+    "hash": "sha256-J7KIIyVKpInAlMQKMUzhV1/XkG7rUh5ja7j9LcKYHy8="
   },
   "milou": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/milou-6.7.4.tar.xz",
-    "hash": "sha256-iO2RGbd3xxB2V7R7aK80osLeQi9wnRQJt8LXchRj4kc="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/milou-6.7.5.tar.xz",
+    "hash": "sha256-tDx8t2UQmpGtnvfVhWxFhLOANJg3uvY8zKS0WmeSWrU="
   },
   "ocean-sound-theme": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/ocean-sound-theme-6.7.4.tar.xz",
-    "hash": "sha256-PQNo6ZI4j84AFeNiJ3gGKmeCe2YLrmq1UehzrhijBFw="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/ocean-sound-theme-6.7.5.tar.xz",
+    "hash": "sha256-RS5asE9eLXy/k1fk4Sut+Ek679pDe6Ew6zjJ5RExO3I="
   },
   "oxygen": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/oxygen-6.7.4.tar.xz",
-    "hash": "sha256-nmSsgKAe2QQRC4gjLlCceukg1tixICiA/1V+XGIZGa8="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/oxygen-6.7.5.tar.xz",
+    "hash": "sha256-/6S5aRl/bgmm7k9GiSXmciNmbXYe6YAajqYS4Jt1YDc="
   },
   "oxygen-sounds": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/oxygen-sounds-6.7.4.tar.xz",
-    "hash": "sha256-TnuUJUTl697NpesjpoWKwqlCnAxU/7qKJFXx/0ucqd4="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/oxygen-sounds-6.7.5.tar.xz",
+    "hash": "sha256-DMW2AATY/rix3gMstdPAVsmPYqhxNYm5C0ceWUPjGtk="
   },
   "plasma-activities": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-activities-6.7.4.tar.xz",
-    "hash": "sha256-+ZDohxWGx7r+NUVgmwcbFMMCEQXMkPYD2s9F4uAYXCo="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-activities-6.7.5.tar.xz",
+    "hash": "sha256-2T8xtvM3M604AwmPT2IuVePvUstc2X5iGnuAPm8OP3w="
   },
   "plasma-activities-stats": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-activities-stats-6.7.4.tar.xz",
-    "hash": "sha256-mLiINyx/dMYLAq9uHKixj+gmJ0j+v14EgL0OzJ4r3e8="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-activities-stats-6.7.5.tar.xz",
+    "hash": "sha256-mJY5binVhBx6D0KBTO0Bq1j8rUBqVS3e4slQ8gVUms8="
   },
   "plasma-bigscreen": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-bigscreen-6.7.4.tar.xz",
-    "hash": "sha256-X7duN3fOA71N7RGfsWnv6zCKOPQ97ACRlxWKvsE0RBw="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-bigscreen-6.7.5.tar.xz",
+    "hash": "sha256-/QC4/9ahwP1wWKzQYJgRCwC1yh3HIBZwWPrWXSq1C9w="
   },
   "plasma-browser-integration": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-browser-integration-6.7.4.tar.xz",
-    "hash": "sha256-KY7l4UyTXdgRrTaGoqZCL+jS6n8LaUZZUmjGrGslIyU="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-browser-integration-6.7.5.tar.xz",
+    "hash": "sha256-2IvfhamQtP+BngiEPHT6oXcV0UQZmBu+JPaOx8/wuM4="
   },
   "plasma-desktop": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-desktop-6.7.4.tar.xz",
-    "hash": "sha256-wvDCt6twy9me8X/61MMRfasS72pxeQ2jPjlog4ZHSWI="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-desktop-6.7.5.tar.xz",
+    "hash": "sha256-B5/Pa4fXv2Xj8qRnDWBfrJRpNEwnmihamK1UkzLXtT4="
   },
   "plasma-dialer": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-dialer-6.7.4.tar.xz",
-    "hash": "sha256-vvIiQ9ZLtrPt3sPbEzTZs97rwOoGXnHgWK760TUOtYc="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-dialer-6.7.5.tar.xz",
+    "hash": "sha256-VQTqVFJOojKqyl42zlQuN2dAwY0Cn+RR1Y8htQY8Acs="
   },
   "plasma-disks": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-disks-6.7.4.tar.xz",
-    "hash": "sha256-Iy1/Y0PlyKXFz8/04PgP39AGPkq6eevYpDHGbZpYwTo="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-disks-6.7.5.tar.xz",
+    "hash": "sha256-NBJc0x5VnU0P70m7M6b/wYAxEqF0la4b+89ei+2kZMQ="
   },
   "plasma-firewall": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-firewall-6.7.4.tar.xz",
-    "hash": "sha256-fybCo7/JNd3pk28cxhHaxM+TbX19PLPqQfFBBk66rFY="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-firewall-6.7.5.tar.xz",
+    "hash": "sha256-rbxqYtJyo4ZkYSdLt43kng+DyZcSJfYZrbMEI5m+aZc="
   },
   "plasma-integration": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-integration-6.7.4.tar.xz",
-    "hash": "sha256-VOZbEXBJnMxWf5u3WGgJ1HOepyjvzxvId9FwnbbnNHo="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-integration-6.7.5.tar.xz",
+    "hash": "sha256-B4bEny81d0Tg9M/aSfVShPqhqX2oWmZ8ps8dirB6/4k="
   },
   "plasma-keyboard": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-keyboard-6.7.4.tar.xz",
-    "hash": "sha256-e7z23z5POqLwxZ4z/cXPyTN3wENpKD8ZAL6Pe4/hlKE="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-keyboard-6.7.5.tar.xz",
+    "hash": "sha256-DdkSEjCObGmZ21W5W1tGLK3Cdmk1Jy6cry8Ti5oGN4g="
   },
   "plasma-login-manager": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-login-manager-6.7.4.tar.xz",
-    "hash": "sha256-i6X5pbMbLLCdaEbFkNCYkdrbmlYlQmuFUldymQk7Z/0="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-login-manager-6.7.5.tar.xz",
+    "hash": "sha256-btfDu6wcebwaIcMwkjgEqmw/cg+v1qzLGmofraaE6E8="
   },
   "plasma-mobile": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-mobile-6.7.4.tar.xz",
-    "hash": "sha256-N4CF91ywN4pG+hLMZ4oOh/K/nxdx61FHMNqLCmF+i+w="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-mobile-6.7.5.tar.xz",
+    "hash": "sha256-4l1TcHvjv4aq0rJxK83LkTP3x1pUxDRyTeVmOqeLdz8="
   },
   "plasma-nano": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-nano-6.7.4.tar.xz",
-    "hash": "sha256-A+qXtXhW3xurYYWVuHd+UZ2OJExvLZ13/a/PVTx9WIU="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-nano-6.7.5.tar.xz",
+    "hash": "sha256-mlNW9lJtrsCHPI3TXZjYgSLCvHc562n7lYUUamdy8gI="
   },
   "plasma-nm": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-nm-6.7.4.tar.xz",
-    "hash": "sha256-xNSeCAclEO0dLqnhJNz0k6hkWDkcdW0UqqwowsCn5IQ="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-nm-6.7.5.tar.xz",
+    "hash": "sha256-ZGn/ieJtRFZSkslo31lbOmjzU3ByVbpIclwbripn874="
   },
   "plasma-pa": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-pa-6.7.4.tar.xz",
-    "hash": "sha256-QZw8/hXy8wk8QlXYSiRwjdetKNos6Az+41Ifdhumk34="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-pa-6.7.5.tar.xz",
+    "hash": "sha256-T+KFeWk4WM2vNNW34ltEHT5lMFj/GFechZbrilciGiU="
   },
   "plasma-sdk": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-sdk-6.7.4.tar.xz",
-    "hash": "sha256-nJfD79gh6L0hTx05Ph+bJiQqq5uAmRRtN+qt3wnZEHA="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-sdk-6.7.5.tar.xz",
+    "hash": "sha256-stbPs22+akCPIsndq9rmI+t6oN4VSFgn8wpyWmRebg8="
   },
   "plasma-setup": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-setup-6.7.4.tar.xz",
-    "hash": "sha256-2Ndhx4xOpR634rk0LxD74LRtTO3+7rUVDJ04ey63nQM="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-setup-6.7.5.tar.xz",
+    "hash": "sha256-ZLwDLvnoplSfwt2LX6ZBGOJdplLj3orbHJdO+9MyWN0="
   },
   "plasma-systemmonitor": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-systemmonitor-6.7.4.tar.xz",
-    "hash": "sha256-gGlPnWg6NyARYZf3iZ5HoLEPAaRqZq9l7geeIUWJeo0="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-systemmonitor-6.7.5.tar.xz",
+    "hash": "sha256-Vwjo8OGDPggpFEoUq6HxdyYmYcxXsgxKWjS/1pc9Hxs="
   },
   "plasma-thunderbolt": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-thunderbolt-6.7.4.tar.xz",
-    "hash": "sha256-zEBiX8UdHRV24C50EfJCb+9h94/257wU2z8oGAMqUwk="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-thunderbolt-6.7.5.tar.xz",
+    "hash": "sha256-2BecNT+J3g7uaWGeMAud+bd4j85IZM+yzhJV8LxpFmQ="
   },
   "plasma-vault": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-vault-6.7.4.tar.xz",
-    "hash": "sha256-bxi4XJvaaMwnGpDS8nW/rUFPWIglwyQx4muEP4/FcRM="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-vault-6.7.5.tar.xz",
+    "hash": "sha256-KiW7K9dcnZKJTT51oZsrywGtqpN5gFeflCLowd+E3aU="
   },
   "plasma-welcome": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-welcome-6.7.4.tar.xz",
-    "hash": "sha256-2YYkQKFoIMoAq7IjY75X6bFWrcdttpLU0Eyr0+hiqz0="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-welcome-6.7.5.tar.xz",
+    "hash": "sha256-iUE3+GU9MxH65QugxwvcTIA2+PFQgqWD2bO7TvUbGLo="
   },
   "plasma-workspace": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-workspace-6.7.4.tar.xz",
-    "hash": "sha256-Iew8ACkp62U3ehrg6xBbmrb2CASdrFST4Yj1G9UDmNU="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-workspace-6.7.5.tar.xz",
+    "hash": "sha256-lKsh4iQ7eHb2XDFfHlRQgcZDf1vQoEHKT7bCUzrodMk="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma-workspace-wallpapers-6.7.4.tar.xz",
-    "hash": "sha256-0Lq5sBgkgKQf4MZ3ofXU0cMIjg86pog6C8JUI9lOz9A="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma-workspace-wallpapers-6.7.5.tar.xz",
+    "hash": "sha256-xIGsS5N6KxsIDDJz4FV80MnVe2RBVrlBkCSD/Y4WRrU="
   },
   "plasma5support": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plasma5support-6.7.4.tar.xz",
-    "hash": "sha256-eT/WdgRUfzTG7MiRBMnTnFbTiLa3MYEwLlyNd1eC5t0="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plasma5support-6.7.5.tar.xz",
+    "hash": "sha256-3NWNKAucP5VwsXkBNPaSN07K5jPNFcYLHudpR9VUPoA="
   },
   "plymouth-kcm": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/plymouth-kcm-6.7.4.tar.xz",
-    "hash": "sha256-zGVlGUkxnJnaQLyYceL+Z8o9kb9BTnN4T/oHbMh0yzU="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/plymouth-kcm-6.7.5.tar.xz",
+    "hash": "sha256-znI9Z+a4zXG26zU+h8EPaYoJXqfUVb7nA9i6WeeT5X4="
   },
   "polkit-kde-agent-1": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/polkit-kde-agent-1-6.7.4.tar.xz",
-    "hash": "sha256-2AaZV1wIgkr4H8DircHEjF6apGapuAvCluA5STZzbgo="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/polkit-kde-agent-1-6.7.5.tar.xz",
+    "hash": "sha256-+3Md2XnAKWmUte/jewqc3uxecE+RVlVAkw7/29fv7lg="
   },
   "powerdevil": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/powerdevil-6.7.4.tar.xz",
-    "hash": "sha256-z9UxcvFotagMunq4XnuSn218fg+oDtDUjaFAtafWmOM="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/powerdevil-6.7.5.tar.xz",
+    "hash": "sha256-anOPzPAeTRsQ/qaP+LQEpAb5W8Nvy1k7zHD6+xxTJYs="
   },
   "print-manager": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/print-manager-6.7.4.tar.xz",
-    "hash": "sha256-S84JXG3JYHsgVRsOpcXry1aklRDuDALTRFcmBNdBaGg="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/print-manager-6.7.5.tar.xz",
+    "hash": "sha256-8WWDkKcQTyuAYXbxiOo48UjnkAy5KLTd/K4GFq9S9s4="
   },
   "qqc2-breeze-style": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/qqc2-breeze-style-6.7.4.tar.xz",
-    "hash": "sha256-OuDJjTvb49GQn4ZucxtKCXH5C4wnQ1PWflgdIxR0ypg="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/qqc2-breeze-style-6.7.5.tar.xz",
+    "hash": "sha256-eI8GmMkEESzDO/b4+0RrLk/XIx04wJVcvDuqUNN10e4="
   },
   "sddm-kcm": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/sddm-kcm-6.7.4.tar.xz",
-    "hash": "sha256-4pSYZ0v1QUDf7ISAGGzdDaUVouYpLHMyCK3rQXVRKWk="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/sddm-kcm-6.7.5.tar.xz",
+    "hash": "sha256-t2QdFZlvWQ3yfY+CDf/HnYPOnk4ZqI8Dux2GUfqiWIc="
   },
   "spacebar": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/spacebar-6.7.4.tar.xz",
-    "hash": "sha256-BLcNuG/AAosztkYhhSXDvwgUgLEAScjPtKT1I2lU6S4="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/spacebar-6.7.5.tar.xz",
+    "hash": "sha256-agcuPs2EmlEhSCQfJEktDYEDMd6r4K/gCntSbvqmSjE="
   },
   "spectacle": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/spectacle-6.7.4.tar.xz",
-    "hash": "sha256-XGH/2bN8pjhLdU1EoFHI+Xmrd5hPkufd86HBUVbWVmU="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/spectacle-6.7.5.tar.xz",
+    "hash": "sha256-KmOo2jMfkkng/wCRo48vqUbHuFx7cTO9i2DdUk6OAbg="
   },
   "systemsettings": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/systemsettings-6.7.4.tar.xz",
-    "hash": "sha256-WiVLz3y+7QTuP0B7XoZgmZL5eNhzTnb6JLSvr71mODw="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/systemsettings-6.7.5.tar.xz",
+    "hash": "sha256-MXohFlcJ1heW+6GfVFQ5dXf/2KqWZVsp3ShqHfJSzds="
   },
   "union": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/union-6.7.4.tar.xz",
-    "hash": "sha256-sag9xrgx+z5G0Y1MZEGCLJTjhime83uBYUghVIDTJaw="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/union-6.7.5.tar.xz",
+    "hash": "sha256-3up0mstxA1flb84HGY4947rUvfqVKY4YXjjriTj40sg="
   },
   "wacomtablet": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/wacomtablet-6.7.4.tar.xz",
-    "hash": "sha256-I2xnFHstpwHkK9nj6pnMRE4GFTk9Ag4CkIPASs1YZWk="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/wacomtablet-6.7.5.tar.xz",
+    "hash": "sha256-9mjx29GNX5BgsBbbxWZ2GbIU5OasBFa+fTIiFMIOnL4="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.7.4",
-    "url": "mirror://kde/stable/plasma/6.7.4/xdg-desktop-portal-kde-6.7.4.tar.xz",
-    "hash": "sha256-u0uVXi9SqDLyIdP7cYLOv5IGU6CtHjIBq9KfE01MM/M="
+    "version": "6.7.5",
+    "url": "mirror://kde/stable/plasma/6.7.5/xdg-desktop-portal-kde-6.7.5.tar.xz",
+    "hash": "sha256-Xr7cPc9QjoXy97vd/6LMpoBWUP/h3ONQxKHfxdLwfFA="
   }
 }
\ No newline at end of file
diff --git a/pkgs/kde/plasma/kdeplasma-addons/default.nix b/pkgs/kde/plasma/kdeplasma-addons/default.nix
index 1e33f1fcdc5b..17d4bcae96e4 100644
--- a/pkgs/kde/plasma/kdeplasma-addons/default.nix
+++ b/pkgs/kde/plasma/kdeplasma-addons/default.nix
@@ -19,7 +19,7 @@ mkKdeDerivation rec {
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version cargoRoot;
     src = sources.${pname};
-    hash = "sha256-2gtz9D05VloEKkQGF9/0fuMrFUtp2NpE/mcEd7D3Gkc=";
+    hash = "sha256-HfHiue3hWZc243gYI9VfIi5c30itWhU22+ZEwoy8gPY=";
   };
 
   extraNativeBuildInputs = [
diff --git a/pkgs/kde/plasma/kwin/default.nix b/pkgs/kde/plasma/kwin/default.nix
index 2d4a2861240a..55538a99fba5 100644
--- a/pkgs/kde/plasma/kwin/default.nix
+++ b/pkgs/kde/plasma/kwin/default.nix
@@ -17,7 +17,6 @@
   lcms2,
   pipewire,
   python3,
-  fetchpatch,
 }:
 mkKdeDerivation {
   pname = "kwin";
@@ -25,13 +24,6 @@ mkKdeDerivation {
   patches = [
     ./0003-plugins-qpa-allow-using-nixos-wrapper.patch
     ./0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
-
-    # backport crash fix with latest Mesa
-    # FIXME: remove in next update
-    (fetchpatch {
-      url = "https://invent.kde.org/plasma/kwin/-/commit/2d0613acd044544e79b034b1cbc248664edf2884.diff";
-      hash = "sha256-dpflStJ01aChNYDO+dfI67LhLWoC3sovaAza1AIck1E=";
-    })
   ];
 
   postPatch = ''
