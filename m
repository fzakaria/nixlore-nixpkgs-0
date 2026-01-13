From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.5.4 -> 6.5.5
Date: Tue, 13 Jan 2026 15:11:50 +0000
Message-ID: <479715.patch.1d6a2bd1f2d3@nixpkgs.nixlore.dev>
In-Reply-To: <479715@nixpkgs.nixlore.dev>
References: <479715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479715/commits/1d6a2bd1f2d322ce576fa2cf3a92aed9ffc18d6f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit de254096282afbf7cf209816232712d9fb559e90)
---
 pkgs/kde/generated/sources/plasma.json | 420 ++++++++++++-------------
 pkgs/kde/plasma/kwin/default.nix       |   6 -
 2 files changed, 210 insertions(+), 216 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index 6c55f96fd06f..d8590511163a 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,352 +1,352 @@
 {
   "aurorae": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/aurorae-6.5.4.tar.xz",
-    "hash": "sha256-+88IekKANr5effxH5nb3OzZHE6azPWbf+lDqa97vsXY="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/aurorae-6.5.5.tar.xz",
+    "hash": "sha256-qNAe3T8EbtQbMtTxDSP3vi0F5puDb1s1jplLJAXHMJI="
   },
   "bluedevil": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/bluedevil-6.5.4.tar.xz",
-    "hash": "sha256-OBPu54ecgYHPFrW8cDsFZYaO390GLZ7DhHnEBsuzJPE="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/bluedevil-6.5.5.tar.xz",
+    "hash": "sha256-0rNLzQRC70xof9Uc0Gy2RPr9zTfcXkYk1lhMzb5ZzbY="
   },
   "breeze": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/breeze-6.5.4.tar.xz",
-    "hash": "sha256-K1Cy6P8lDKeC/2X46lFAEh1UTYuLpOqjRdYiToB2w9E="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/breeze-6.5.5.tar.xz",
+    "hash": "sha256-CbP3vSOGxLkcQYRi8CsgNRDyrohIk5jvBeC23eo6pZA="
   },
   "breeze-grub": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/breeze-grub-6.5.4.tar.xz",
-    "hash": "sha256-nyb6GML1WysYFjr/Z7gwxx8soSniBLRUycZ1c9tpEVY="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/breeze-grub-6.5.5.tar.xz",
+    "hash": "sha256-GlRlY8ibuziyicPMdXW0prs2PQZ5XRK2zjlGm8dxwp4="
   },
   "breeze-gtk": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/breeze-gtk-6.5.4.tar.xz",
-    "hash": "sha256-nKoO1Av8nW5cuZeC+uugUnE/G5n86/qjJuGALRaKNks="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/breeze-gtk-6.5.5.tar.xz",
+    "hash": "sha256-NdpOC4+7FowU5hGFJ9YZCJt6zD8SjiCowK2ECWtU0oE="
   },
   "breeze-plymouth": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/breeze-plymouth-6.5.4.tar.xz",
-    "hash": "sha256-mq4caQ/Luwai0QkDBDSWDgWYKw50KAZvq33y2YJJzGM="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/breeze-plymouth-6.5.5.tar.xz",
+    "hash": "sha256-e7c4A55yRick+SUC6A7kQE+fD8POUbOmj+/7HcesOy0="
   },
   "discover": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/discover-6.5.4.tar.xz",
-    "hash": "sha256-oVq82Akoj2/x+XXE4WweajmdXh4PAriFUMU9Dd0Qjk4="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/discover-6.5.5.tar.xz",
+    "hash": "sha256-QgLdLYVLcWwVsvN0ll9cGvaZFdN5wlvL1ND7z3NpljQ="
   },
   "drkonqi": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/drkonqi-6.5.4.tar.xz",
-    "hash": "sha256-7Mo3qm/aOpcZxO/aeg066sFTwOfQuvUvJ2SDDSSl4+0="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/drkonqi-6.5.5.tar.xz",
+    "hash": "sha256-eanuDxAR/HgTykGdjICYzjvp/3QTbTvYDvcw+3VH948="
   },
   "flatpak-kcm": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/flatpak-kcm-6.5.4.tar.xz",
-    "hash": "sha256-DbNbXxYR53ps7ShEhLIqgagus9JridxlFTr4xeeAEbk="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/flatpak-kcm-6.5.5.tar.xz",
+    "hash": "sha256-8iyDv0Su1oI41ZvSll1Bf0vnLbW5apslwvYEnZlR0gY="
   },
   "kactivitymanagerd": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/kactivitymanagerd-6.5.4.tar.xz",
-    "hash": "sha256-JbbLsIRwmuBUgvG0NEu0NZhmpM37lmU44xCImvJJc0g="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/kactivitymanagerd-6.5.5.tar.xz",
+    "hash": "sha256-h6D4hl8YD8adyrL+ddmoQPs5yZOTwdN8EaPTowFx+/g="
   },
   "kde-cli-tools": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/kde-cli-tools-6.5.4.tar.xz",
-    "hash": "sha256-iP5DNUKczshC3pDqqIGTDszSm8lHUoyvb+Esk+YJ77Y="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/kde-cli-tools-6.5.5.tar.xz",
+    "hash": "sha256-CDtdPI5jFVVFR+H8U4x9nwZx4I98UvK8Clo0UCehInk="
   },
   "kde-gtk-config": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/kde-gtk-config-6.5.4.tar.xz",
-    "hash": "sha256-N0dJbEdpGtsJEWsbhVh6ekQBWyUSnIoE+moqH63tJKg="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/kde-gtk-config-6.5.5.tar.xz",
+    "hash": "sha256-ZmtKXtH8uWnJjBArVHfDUdBzQi1PqA64SkGwB9nZiFo="
   },
   "kdecoration": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/kdecoration-6.5.4.tar.xz",
-    "hash": "sha256-CIzTUnNbCZavj5GVTBjYN8n6O02KVFsIzDMZsQqiDvc="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/kdecoration-6.5.5.tar.xz",
+    "hash": "sha256-3CF7xjdPB6QntteN5nexh46a9HNSxq3euJQmIRtTaBo="
   },
   "kdeplasma-addons": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/kdeplasma-addons-6.5.4.tar.xz",
-    "hash": "sha256-JRBkaaaB82P3tBX7Jtia7Vc03CNxg5aXovBf1FWLQW8="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/kdeplasma-addons-6.5.5.tar.xz",
+    "hash": "sha256-MrabmHJYmYuVAXzwirodhbmGMDvVnhu8YA7RLiGE9cs="
   },
   "kgamma": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/kgamma-6.5.4.tar.xz",
-    "hash": "sha256-Ezq5LfMlQ3H9F93wUTaRfygW40+aCOrrwAml3JXQ4r0="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/kgamma-6.5.5.tar.xz",
+    "hash": "sha256-LDdaJW02wrC8NAeikPuFYY+tTFo9QTELbHFalDi/PjY="
   },
   "kglobalacceld": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/kglobalacceld-6.5.4.tar.xz",
-    "hash": "sha256-Fga1AWtvpVTjpmD8A+Wf00AmneUtbKTuOmLmt53YWNI="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/kglobalacceld-6.5.5.tar.xz",
+    "hash": "sha256-aj5S2VftEB4U2Z4taDD1QzUBfuv6/93sjU/Ldl3cAXY="
   },
   "kinfocenter": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/kinfocenter-6.5.4.tar.xz",
-    "hash": "sha256-qFRmn6yDFb7CBc0XrXmwPLQfn5wPevOngj1kEcaMM8o="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/kinfocenter-6.5.5.tar.xz",
+    "hash": "sha256-VnuPn0yAZBTPQX/Vms6qN0hWlr1rZVrqAf/9bivVuBw="
   },
   "kmenuedit": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/kmenuedit-6.5.4.tar.xz",
-    "hash": "sha256-5X12tCMeVvI3lXyc19imiBpCY4zt5ADR5CprtIoYlqk="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/kmenuedit-6.5.5.tar.xz",
+    "hash": "sha256-RQXYIF4tyNAJ4LuDCACI1JkIXBZ1++21U7Ib0v0fAp8="
   },
   "knighttime": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/knighttime-6.5.4.tar.xz",
-    "hash": "sha256-33u/T+rbzUN9Xpd4WHjF2oKgyeyZvVoB3VeIQywHsMc="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/knighttime-6.5.5.tar.xz",
+    "hash": "sha256-oSQwu3BZ+Ga7Ky9DUZZb61S1TRUC1IKsnztDqV+nNqM="
   },
   "kpipewire": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/kpipewire-6.5.4.tar.xz",
-    "hash": "sha256-/InvfM3Nu9xVuRR0IPX1z4W/OQLAezrgwNv51KI7pIo="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/kpipewire-6.5.5.tar.xz",
+    "hash": "sha256-SqzbRAywnfQYIoqvzhLSVlqJSzqLmPNPBapabx6841Q="
   },
   "krdp": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/krdp-6.5.4.tar.xz",
-    "hash": "sha256-VCfuR//i9snQ1kaToQ8A7fQkWhNak90yc4W7fRkFMIk="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/krdp-6.5.5.tar.xz",
+    "hash": "sha256-gats9wFiATrYcq9h/NEfLNapSP2BUXn9KAy9cRsXOb0="
   },
   "kscreen": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/kscreen-6.5.4.tar.xz",
-    "hash": "sha256-ofJ/FTVWiL0M5EhNtNBjzOwZKJRO3ZYM1EEqyr9fZiU="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/kscreen-6.5.5.tar.xz",
+    "hash": "sha256-B8miMoJeFicynndVaQjfqP7BkWbD+w4eQi/BzQ6DxT8="
   },
   "kscreenlocker": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/kscreenlocker-6.5.4.tar.xz",
-    "hash": "sha256-RwAhqGtIalT10KYx3tw8KwKJmVPf+CSgPFNLYMhiOJk="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/kscreenlocker-6.5.5.tar.xz",
+    "hash": "sha256-FQ1knpJaK9On4QR7fiv16VQWMqMSUv0jrkSPt7QT8z4="
   },
   "ksshaskpass": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/ksshaskpass-6.5.4.tar.xz",
-    "hash": "sha256-T97wef64lj1anlVNwRrOjHKHMndfA0D8H0Oxq6mhaGE="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/ksshaskpass-6.5.5.tar.xz",
+    "hash": "sha256-GR5yn2RCuRa1PcNagwsBiPdOog72UlsyaYOuWBXsa8s="
   },
   "ksystemstats": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/ksystemstats-6.5.4.tar.xz",
-    "hash": "sha256-pTA4IyIht3PGlTEsbNPxGpA74aoYb9TCdN3e2MGsMfs="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/ksystemstats-6.5.5.tar.xz",
+    "hash": "sha256-xRCXQD0ITyL82FNM5vQ5BQtYoqxglTrOLccBJBKtzp0="
   },
   "kwallet-pam": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/kwallet-pam-6.5.4.tar.xz",
-    "hash": "sha256-Ztng423uos53E0uyTDTL+Nz2IxcEYrSpBC9/DmTCfd8="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/kwallet-pam-6.5.5.tar.xz",
+    "hash": "sha256-FPoB/nEyeu/jb+X8eUEzuvfIrUcAq4onMpBN3IPrF7Y="
   },
   "kwayland": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/kwayland-6.5.4.tar.xz",
-    "hash": "sha256-67c3G0AqC+0MxVlmzBDRO0MbKIy30Z4fQVGYU/mOPTk="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/kwayland-6.5.5.tar.xz",
+    "hash": "sha256-XbAQXt7Ox/i0KZQL4dJt/+LZ37sNln6eFr3bCiLP05c="
   },
   "kwayland-integration": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/kwayland-integration-6.5.4.tar.xz",
-    "hash": "sha256-0aQwQ1KbPl4GmHBpYt5WIH25wscWP7TZDDKhZtguQs4="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/kwayland-integration-6.5.5.tar.xz",
+    "hash": "sha256-W0cKgtHfyJ4ZPg/TNQCJXW0kQOeACpJhrQtsEt5ikBI="
   },
   "kwin": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/kwin-6.5.4.tar.xz",
-    "hash": "sha256-JYRD9yGAz1qBQbRAu1GnFKLmfjCGdzYpB5POUNe7HXA="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/kwin-6.5.5.tar.xz",
+    "hash": "sha256-+62EUEQjEXTKeq1FVy0XE9G29lKJ2UysJHdqED8FHkY="
   },
   "kwin-x11": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/kwin-x11-6.5.4.tar.xz",
-    "hash": "sha256-dVdiUjbQwGeTgEyTqS31AYklvG8AncHyBnCfw0cloiU="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/kwin-x11-6.5.5.tar.xz",
+    "hash": "sha256-ibnUEjT2+b/of7Ry13rv0aj5pEfENXFp3PgQrUTpsdQ="
   },
   "kwrited": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/kwrited-6.5.4.tar.xz",
-    "hash": "sha256-jhMPXSHOYkqXTY5yZ0RvMXoX+gEqU9u3XRQPZdq36aY="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/kwrited-6.5.5.tar.xz",
+    "hash": "sha256-0Kzkb9DtiNo+pBv6bicOoWuBRJhbWMX6Aa65q/DZqIw="
   },
   "layer-shell-qt": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/layer-shell-qt-6.5.4.tar.xz",
-    "hash": "sha256-u5XbJT/80p4IGRZWtqVEn4qIAMOCVoc+JSl0m1XqqAo="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/layer-shell-qt-6.5.5.tar.xz",
+    "hash": "sha256-aET+5VuLfLwyDNgwi1FZXvgw1ambTTVbD9WfiP6rLBE="
   },
   "libkscreen": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/libkscreen-6.5.4.tar.xz",
-    "hash": "sha256-mKaE+sAdDT6jCaifAKdznsMiY9849ae5iOdDAq9Ub5Q="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/libkscreen-6.5.5.tar.xz",
+    "hash": "sha256-WVvwbNiwyQaACjTv19k+Ra3Zny9+kkjA6CA6g47IYfk="
   },
   "libksysguard": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/libksysguard-6.5.4.tar.xz",
-    "hash": "sha256-dPNwviRyKvoq55rPPXPtxqI/Dsuo4LcX3pc/XQ2gUI4="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/libksysguard-6.5.5.tar.xz",
+    "hash": "sha256-IrjkgSsd+mrvGPJ9K6ZtbXcCs+TbJQyuSKuUYZbac00="
   },
   "libplasma": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/libplasma-6.5.4.tar.xz",
-    "hash": "sha256-Hunzem8cJr7ANTYNCdgbRNe27Yw/YKFV2Lhkw6ZQBu4="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/libplasma-6.5.5.tar.xz",
+    "hash": "sha256-fYj5vQ+QuQ9NIpDNj6DzfnrzgQoO1Yx9ImoCg4q4pxo="
   },
   "milou": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/milou-6.5.4.tar.xz",
-    "hash": "sha256-3VaTgeooJaR+uz9LmY/TXXU0EfRTUO+wBWbfaBRBtfc="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/milou-6.5.5.tar.xz",
+    "hash": "sha256-6B0JmgLZ+0gA2Zczj8hCjYjIshBw4kqNNtwdChI9id0="
   },
   "ocean-sound-theme": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/ocean-sound-theme-6.5.4.tar.xz",
-    "hash": "sha256-wEzJT3AEe6o6yFBDSRWhGIctV2MHyKHqbtYzT+isvuQ="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/ocean-sound-theme-6.5.5.tar.xz",
+    "hash": "sha256-zmKcyZkKPcOB071Fw3g4phj1ECF2GjdnHnS5pFYkoSw="
   },
   "oxygen": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/oxygen-6.5.4.tar.xz",
-    "hash": "sha256-vz8iRNLlBmK0G8cqrWkm17v1t9Dpa2W43BIwItyDuxI="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/oxygen-6.5.5.tar.xz",
+    "hash": "sha256-oYEUGEqA9gYJ8UwSnud1V458fyp0eksVyCd+EPXKxv4="
   },
   "oxygen-sounds": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/oxygen-sounds-6.5.4.tar.xz",
-    "hash": "sha256-CVh/F4twpdFqzkk3ykoVfzu9SjfCVBXtghUQFov5yZg="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/oxygen-sounds-6.5.5.tar.xz",
+    "hash": "sha256-U7ittiPZdp3zoP9HxeXtTLHA9cB5TvJURpwNqTAbJM8="
   },
   "plasma-activities": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-activities-6.5.4.tar.xz",
-    "hash": "sha256-niLzry86POMIUlZPrFlvSVY09DGcCtI+x2OplKvlBTk="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-activities-6.5.5.tar.xz",
+    "hash": "sha256-T+WYDrzHRwIW2M6TcAPA+TuUFrC2FaP4oEiM0m7lpRE="
   },
   "plasma-activities-stats": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-activities-stats-6.5.4.tar.xz",
-    "hash": "sha256-3xJiOjD0uw60H87MtL6lOBcu8Jtx1qtAobRDr6jfvMo="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-activities-stats-6.5.5.tar.xz",
+    "hash": "sha256-fygbaEDTP5NKQlL9dIRpEzISFEcv5DHlQyuJH40hKhA="
   },
   "plasma-browser-integration": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-browser-integration-6.5.4.tar.xz",
-    "hash": "sha256-OlDZTf/wbr+wOJ5BsHS6FXSowa9sUmqPgTlcltGW3rA="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-browser-integration-6.5.5.tar.xz",
+    "hash": "sha256-iOmizL7vorsvu/+GsZ2KxFF2EAqJFTYoreFz7Wwb2e4="
   },
   "plasma-desktop": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-desktop-6.5.4.tar.xz",
-    "hash": "sha256-4I0YQa36N0rxAByGYEpL8vDVoiMP4fLJJdthzZhLjAw="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-desktop-6.5.5.tar.xz",
+    "hash": "sha256-I2fxJTFXWy5EXNKw+gt1bxUfEOqic1iwlmc1/0ABRsc="
   },
   "plasma-dialer": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-dialer-6.5.4.tar.xz",
-    "hash": "sha256-C196ifp1IJAMeBB2jDdrvXxPPriBo65baLQRfwkjqfI="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-dialer-6.5.5.tar.xz",
+    "hash": "sha256-mxcKj4vt4Gbcpq/faJFN6GUrDTSA9CqRfCdfHUCVG0g="
   },
   "plasma-disks": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-disks-6.5.4.tar.xz",
-    "hash": "sha256-7IboZZwD8L2IZ7sX+odlhu4VrCSq1SiRHevxLFNMcRs="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-disks-6.5.5.tar.xz",
+    "hash": "sha256-3zhj67/R/ckl4BsfyV6QYBakUtd4VKIPyyKXaB3Ea3c="
   },
   "plasma-firewall": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-firewall-6.5.4.tar.xz",
-    "hash": "sha256-LD/k5O/zG2vwaUhf5Y2kfqnZLDXbU88Eml4JUEJEIhA="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-firewall-6.5.5.tar.xz",
+    "hash": "sha256-5Uy2ESvaaC2D7g/cmzY9k+sz5swKDnR65p3lRvL1oFw="
   },
   "plasma-integration": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-integration-6.5.4.tar.xz",
-    "hash": "sha256-QeTBBz+aiFJzOq4/NHOHU/jt4GuYVZHuZ6eY5KCqXiM="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-integration-6.5.5.tar.xz",
+    "hash": "sha256-rVr4WtwHcqH5vNzKUbHL3aLvKJG1HCsbCjiKKFId48U="
   },
   "plasma-mobile": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-mobile-6.5.4.tar.xz",
-    "hash": "sha256-/VqGOZi6velx5LcuezsKl7ADxbB7/HEVvfogX4e9Pgg="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-mobile-6.5.5.tar.xz",
+    "hash": "sha256-hH16ZwE0w20Pe4yjPEGsdyyEoGbHkMdQAnFzm3b/VIA="
   },
   "plasma-nano": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-nano-6.5.4.tar.xz",
-    "hash": "sha256-gOIdbA/L2z1f/CRXOsk4qe/4W7WW0sckGMjbEoVO0GM="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-nano-6.5.5.tar.xz",
+    "hash": "sha256-VMfyoDqsAdtzX72kcpRzx5miE12oaPGHWdMLubYe794="
   },
   "plasma-nm": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-nm-6.5.4.tar.xz",
-    "hash": "sha256-pYTGi+mBro76+qalQzmD1kdUVO4ngG7kHH4qTQhZyK8="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-nm-6.5.5.tar.xz",
+    "hash": "sha256-+wlvG8hfXrHuiugN8ERHmGCYfIvOzUq3Eg/tJTaYwqA="
   },
   "plasma-pa": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-pa-6.5.4.tar.xz",
-    "hash": "sha256-ptuvnYR2Jw7NeAkF321Z0rXclwJXrrqPYmnu0d1/83U="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-pa-6.5.5.tar.xz",
+    "hash": "sha256-Yn6QwWBmmEDSnw/6g/Ul4exp4wbf89w1wdsoJSexpYc="
   },
   "plasma-sdk": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-sdk-6.5.4.tar.xz",
-    "hash": "sha256-DZyudSwhx1+pyHL+dQXONok8hjIQ1ztoeZp1G2VuewM="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-sdk-6.5.5.tar.xz",
+    "hash": "sha256-ttxIUgzNpEFbCqamZQLbcYC80+HYl1pfIEBRnvcJOcQ="
   },
   "plasma-systemmonitor": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-systemmonitor-6.5.4.tar.xz",
-    "hash": "sha256-uGWG8jTCMQHukDJuD1F1GIJ20aBJdZIxZLQR8kAOg2c="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-systemmonitor-6.5.5.tar.xz",
+    "hash": "sha256-i+k/qV1RDytTrIqG9+ZqoQ5UgK82MuQZaJvbWtM+8f4="
   },
   "plasma-thunderbolt": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-thunderbolt-6.5.4.tar.xz",
-    "hash": "sha256-AuklIfhbtqkza2q9c6x4zSLyMqXU9hTEekTV77DGs6g="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-thunderbolt-6.5.5.tar.xz",
+    "hash": "sha256-73uAJxPRw5mIbMJDfD8+pL/Zret0puFbmobvP3s3hik="
   },
   "plasma-vault": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-vault-6.5.4.tar.xz",
-    "hash": "sha256-7NiMm+J+zgC1QoEKcda9KD0bK/GuIlJgVQQWKBXKsMY="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-vault-6.5.5.tar.xz",
+    "hash": "sha256-PR3P9GO8bLfDKGJPep6eMlkagtKDvImxnrngdpzK+nA="
   },
   "plasma-welcome": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-welcome-6.5.4.tar.xz",
-    "hash": "sha256-hU3qQRZWA+oszOtAGpHCIAx/4vI9CrwjH5TbcVosK+g="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-welcome-6.5.5.tar.xz",
+    "hash": "sha256-MuKcqjUHBH94aFeg3RCDCDWDegtbsdZ9S39OVUDgCSA="
   },
   "plasma-workspace": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-workspace-6.5.4.tar.xz",
-    "hash": "sha256-SUtnHXD2fuOC/q7Q3Kcu1n/npCOmM44s2yQR+TvOdB4="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-workspace-6.5.5.tar.xz",
+    "hash": "sha256-KbB2O7vdnidBbc4f2TkkLSWI/u82xMuulBwxlk1TH9Q="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma-workspace-wallpapers-6.5.4.tar.xz",
-    "hash": "sha256-k9byTW4KjZFXi8B98qv8leiCaMSk/dZvJHGhxr+fYvs="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma-workspace-wallpapers-6.5.5.tar.xz",
+    "hash": "sha256-W1n3pDf+K12ML7pGCuikcjeOTEvUL6clqQc1vPXzoLE="
   },
   "plasma5support": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plasma5support-6.5.4.tar.xz",
-    "hash": "sha256-rd62LZ7ubnCgZCh2zgDifkN8/W5tC9ruMaN4wmrD0lg="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plasma5support-6.5.5.tar.xz",
+    "hash": "sha256-Gi8+fruF4qHFTDqjK3EujyhSiXWLosgjbsDcZt2MXP0="
   },
   "plymouth-kcm": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/plymouth-kcm-6.5.4.tar.xz",
-    "hash": "sha256-X+z5WUhcfWFnOXbjBrPz4UGXHfVc1HJdRWcxLoOAQIc="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/plymouth-kcm-6.5.5.tar.xz",
+    "hash": "sha256-/bBtR3PSbhnK+wDPckGh1AJsmoVLyXTQjck6qsy9Eec="
   },
   "polkit-kde-agent-1": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/polkit-kde-agent-1-6.5.4.tar.xz",
-    "hash": "sha256-q0RoQvzWDJp0DDTYUf7vmPyi72AKPJSfLsOFiDj7iiQ="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/polkit-kde-agent-1-6.5.5.tar.xz",
+    "hash": "sha256-512CfltUwOoF56Aa6Qs9PYOd/1/L4JA6vwUn3K4ZPUo="
   },
   "powerdevil": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/powerdevil-6.5.4.tar.xz",
-    "hash": "sha256-meQnt1drGTC7QKNYQZ+brDbjtZ+R/30cTHO7bFgDPho="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/powerdevil-6.5.5.tar.xz",
+    "hash": "sha256-H2fBTQXfnN+GVx3YbDOtkehV5Vlcq6t/Qiib9+Nev+Q="
   },
   "print-manager": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/print-manager-6.5.4.tar.xz",
-    "hash": "sha256-h3YlVrEyf8420tHuxOQPxpA7rdxSBPKKt6QEXoRkZos="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/print-manager-6.5.5.tar.xz",
+    "hash": "sha256-OgSG1T56MXrMR8ManNPMKpvbAxlu5famvvq6jWH4uiU="
   },
   "qqc2-breeze-style": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/qqc2-breeze-style-6.5.4.tar.xz",
-    "hash": "sha256-qTZpnFZY4Rc3dGiDF34pxx0PDNqRsKWuSZ4fv5LffA8="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/qqc2-breeze-style-6.5.5.tar.xz",
+    "hash": "sha256-HOe2QVcPcRHXUbVEAOgIMuDDEi08tqTCoBsWwu1xta8="
   },
   "sddm-kcm": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/sddm-kcm-6.5.4.tar.xz",
-    "hash": "sha256-4J+cYbWJ0eGA5EXTCYyNLuaQ/5JlZq59w6IB1BCv3rc="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/sddm-kcm-6.5.5.tar.xz",
+    "hash": "sha256-7Xt1fRcnYcH/wbLxdm3Q8cpAGBgGSVb48cLUxaoLPU8="
   },
   "spacebar": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/spacebar-6.5.4.tar.xz",
-    "hash": "sha256-R2CWpBJVnayKunYwdAzSsDfyMuG/RQlvYQrYkBmWQFk="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/spacebar-6.5.5.tar.xz",
+    "hash": "sha256-bnc21uA1YWUgieQA/E/OoSWfCo8c1mLuJODzF+y3uz0="
   },
   "spectacle": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/spectacle-6.5.4.tar.xz",
-    "hash": "sha256-s1bdk2LZVXIC2H1VYc5F7d4o+etKsOOP07iSYj8tS8E="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/spectacle-6.5.5.tar.xz",
+    "hash": "sha256-HZQquMgRUDNmdve7NX3+25r6kDvnHJCV43DZTIF1kro="
   },
   "systemsettings": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/systemsettings-6.5.4.tar.xz",
-    "hash": "sha256-eY72yCYQX0Qzlhr1mpoYL/do1YvUpRbhjJEuUCBgOAM="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/systemsettings-6.5.5.tar.xz",
+    "hash": "sha256-hnf+B+ZrrXh+fvQ+k1KWwgGXOk7JUFugDW86/kscwsY="
   },
   "wacomtablet": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/wacomtablet-6.5.4.tar.xz",
-    "hash": "sha256-Tif/a3wDoMYkACCIrerDomfYl9sgjSdVVitIGasJpr4="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/wacomtablet-6.5.5.tar.xz",
+    "hash": "sha256-vgyVThmE6Iw/W43NaWVIG9UOua/lElYsEzH0YMG0Z9I="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.5.4",
-    "url": "mirror://kde/stable/plasma/6.5.4/xdg-desktop-portal-kde-6.5.4.tar.xz",
-    "hash": "sha256-ALPyDbI3kA6wFaEAlfuF0yTagIDSCrr931ywROsSUWs="
+    "version": "6.5.5",
+    "url": "mirror://kde/stable/plasma/6.5.5/xdg-desktop-portal-kde-6.5.5.tar.xz",
+    "hash": "sha256-oofxhnoFs5oiYoXwEPsiV0LnZYMcuBy8HqiCA1n4zSk="
   }
 }
\ No newline at end of file
diff --git a/pkgs/kde/plasma/kwin/default.nix b/pkgs/kde/plasma/kwin/default.nix
index c1532a037c8b..8b8244c0fdae 100644
--- a/pkgs/kde/plasma/kwin/default.nix
+++ b/pkgs/kde/plasma/kwin/default.nix
@@ -26,12 +26,6 @@ mkKdeDerivation {
     ./0003-plugins-qpa-allow-using-nixos-wrapper.patch
     ./0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
     ./0001-Lower-CAP_SYS_NICE-from-the-ambient-set.patch
-
-    # backport crash fix recommended by upstream
-    (fetchpatch {
-      url = "https://invent.kde.org/plasma/kwin/-/commit/ef4504320de2c3a7c7aebcf083d75db361f802ae.diff";
-      hash = "sha256-aYUXlpnvtzWd5bJ3Y9NKDBqAg0x+4enaUTnyZiZCB48=";
-    })
   ];
 
   postPatch = ''
