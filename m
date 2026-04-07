From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.6.3 -> 6.6.4
Date: Tue, 07 Apr 2026 14:58:44 +0000
Message-ID: <507633.patch.02ce591d4ba7@nixpkgs.nixlore.dev>
In-Reply-To: <507633@nixpkgs.nixlore.dev>
References: <507633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507633/commits/02ce591d4ba7c3ccc665dacf4d70b20b6506085f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 438 ++++++++++++-------------
 pkgs/kde/plasma/kwin/default.nix       |   7 -
 2 files changed, 219 insertions(+), 226 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index b5493ed8317f..873f8c824f10 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,367 +1,367 @@
 {
   "aurorae": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/aurorae-6.6.3.tar.xz",
-    "hash": "sha256-Khlv6naYDyC1O72U9e96a17gi2i6ehpZF6eAt4nFfpE="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/aurorae-6.6.4.tar.xz",
+    "hash": "sha256-99vILeBqU90sP/VK5UI1FIXNWyfgcfraW7f8h5EQVPM="
   },
   "bluedevil": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/bluedevil-6.6.3.tar.xz",
-    "hash": "sha256-jYo2K38HQNugBhWczS+EwuMqEM8/Whr+O2nbBF7F81g="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/bluedevil-6.6.4.tar.xz",
+    "hash": "sha256-10o2fEUgja7Qwvryr+6qfOCmcgnILwU4XMQ+d+jDf78="
   },
   "breeze": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/breeze-6.6.3.tar.xz",
-    "hash": "sha256-MYJvCUpEeHPCSwHGc5L5bwE1pATMIZxLlpORoi3dMd0="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/breeze-6.6.4.tar.xz",
+    "hash": "sha256-FeyYxb2uXLdiwWKiquh2BVMeIM+Ap+vqo26NaUAY/9o="
   },
   "breeze-grub": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/breeze-grub-6.6.3.tar.xz",
-    "hash": "sha256-jeiL2Ye3QdomRZJbz08HuEXyxoVgLKqO7vGE3FM2bSk="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/breeze-grub-6.6.4.tar.xz",
+    "hash": "sha256-BKTB0WebO6b5/wnS8o/7IvrvRY84kEuSIu8lK34VElg="
   },
   "breeze-gtk": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/breeze-gtk-6.6.3.tar.xz",
-    "hash": "sha256-MuLllH1dJsGuICD+ynkwLS7qVLzmVaZZbdNN9WVuXo0="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/breeze-gtk-6.6.4.tar.xz",
+    "hash": "sha256-XuMyoxxehtbdCju3zZpD4XatwlgvLjt9XgwvqbkOl3Q="
   },
   "breeze-plymouth": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/breeze-plymouth-6.6.3.tar.xz",
-    "hash": "sha256-TCgh1RkYWStA586eZdlDPYD63lF3p/VZ3052SvdcNgk="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/breeze-plymouth-6.6.4.tar.xz",
+    "hash": "sha256-UqTMsq9dY8bQRsYghIURj421Hq9Rxrh19z8mbTkwLxo="
   },
   "discover": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/discover-6.6.3.tar.xz",
-    "hash": "sha256-XTeRY3fSxirmMHRcAWDlAEyWsr1NRfxs7nE0tSSeYt0="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/discover-6.6.4.tar.xz",
+    "hash": "sha256-3Wc6/q0wBU90kqiCouWKrWywxSBW+LUDoCe85eBO9No="
   },
   "drkonqi": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/drkonqi-6.6.3.tar.xz",
-    "hash": "sha256-PsXgcdpW7FRaCqXs/vwEw1/jk00d3DPB70lA2E0sy3I="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/drkonqi-6.6.4.tar.xz",
+    "hash": "sha256-bMq+potxeMa2r0uYozLxrnslbTiousOE+j5Zujlyo+U="
   },
   "flatpak-kcm": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/flatpak-kcm-6.6.3.tar.xz",
-    "hash": "sha256-lGu3GK2uQ6WsdZgZntoIenTc7EzI147MRaq60sFqYYk="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/flatpak-kcm-6.6.4.tar.xz",
+    "hash": "sha256-sx07bHsnxZeshSkUHK/gFt9JP+QmBZY3sPcfSICNOUs="
   },
   "kactivitymanagerd": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/kactivitymanagerd-6.6.3.tar.xz",
-    "hash": "sha256-hYvqccxkuyki7wbVwSW1rdrqLYwJW/PciHWiX1uMM0E="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/kactivitymanagerd-6.6.4.tar.xz",
+    "hash": "sha256-tAWvDEitR+5PLHD9Kirvnu5SESDBXKw/eJRb0OD7MWY="
   },
   "kde-cli-tools": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/kde-cli-tools-6.6.3.tar.xz",
-    "hash": "sha256-tRKUpi0N07wCMqO5sDFEBXF6pQgfr6SERbXGaxiZ3vY="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/kde-cli-tools-6.6.4.tar.xz",
+    "hash": "sha256-DXzdeHWpcHaPChc3SNbjARV63Kwux7a2Iz95IndJdwQ="
   },
   "kde-gtk-config": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/kde-gtk-config-6.6.3.tar.xz",
-    "hash": "sha256-S1qIYgzqEcbCnjNkbgiTqyvIJcHWSAyD5gVyoVPjQQM="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/kde-gtk-config-6.6.4.tar.xz",
+    "hash": "sha256-qCNHoucZ4AQJ9z8tD8e096xEMt0x/sDhMte/EtBtp98="
   },
   "kdecoration": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/kdecoration-6.6.3.tar.xz",
-    "hash": "sha256-B2DhgiNNebOmk9EpIChMm4ZMQ395fbzVJhiNdht94+k="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/kdecoration-6.6.4.tar.xz",
+    "hash": "sha256-INlCSgGPq79imHvBOHQQaK4jhPMSimHyPZBv9PQqVQU="
   },
   "kdeplasma-addons": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/kdeplasma-addons-6.6.3.tar.xz",
-    "hash": "sha256-6cmepSg9cI/gYlfydzE/36GbzPr4FIKiilD84L//KUc="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/kdeplasma-addons-6.6.4.tar.xz",
+    "hash": "sha256-vZefq1AhAK9eOVAaamj9q6y3R/9/RqnSKgEITKAJPK4="
   },
   "kgamma": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/kgamma-6.6.3.tar.xz",
-    "hash": "sha256-bBM3CALhRZXyTz/UdaUM0nE4+a9f6HPfMGuQ2e4pVtY="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/kgamma-6.6.4.tar.xz",
+    "hash": "sha256-p9PfFOXgFjmeMOBpI8BHiixAo6kV4Gq/BwvZfpOB8aM="
   },
   "kglobalacceld": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/kglobalacceld-6.6.3.tar.xz",
-    "hash": "sha256-vLXUMUbfAW/laEAZElON6McOAcTm2nh0Dm8hgaiynqc="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/kglobalacceld-6.6.4.tar.xz",
+    "hash": "sha256-wKfrxCDBEgb/wL6hzEtRZU/C0jWwfMs8XwrpcTBJ0Sw="
   },
   "kinfocenter": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/kinfocenter-6.6.3.tar.xz",
-    "hash": "sha256-YQxHO99VSXEFoo5c6mdAFEbYPRvRuX7VbE4Hvn2gyBM="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/kinfocenter-6.6.4.tar.xz",
+    "hash": "sha256-JH9Y3SXQj6loq4O0LLjcdnEKzsVJad/zExOnVWYiaoI="
   },
   "kmenuedit": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/kmenuedit-6.6.3.tar.xz",
-    "hash": "sha256-YDClIgSlRkI/+sgDZZqH3O02UNwSHWeYyu/7MUPD3EM="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/kmenuedit-6.6.4.tar.xz",
+    "hash": "sha256-sJjBdmI+nYSOgMdpwYV7pzCRh+JwTlPlbF7/hNyJdg8="
   },
   "knighttime": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/knighttime-6.6.3.tar.xz",
-    "hash": "sha256-l/YS62yuDuOa01ebuRJNcBdRyD/QLNP17RIIlrExOiE="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/knighttime-6.6.4.tar.xz",
+    "hash": "sha256-ltQ87a0fHUgZp8dBik647SbMILR6F62oZf+w8lci7ns="
   },
   "kpipewire": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/kpipewire-6.6.3.tar.xz",
-    "hash": "sha256-N1g5OtLf0yB0oxxwXYQNdCoHRzGYO0iZlYKfGGNtniE="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/kpipewire-6.6.4.tar.xz",
+    "hash": "sha256-G57yiQvgDulspDl3Cj94QvVKyQHGpH7dPWiv+FwaOo8="
   },
   "krdp": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/krdp-6.6.3.tar.xz",
-    "hash": "sha256-rgMOCuTtemFzkuatUM2ZYm+m5ALuP8rv7DJ62/s39jA="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/krdp-6.6.4.tar.xz",
+    "hash": "sha256-wT+7ejlpRyGHcc3ECZDWyN4dnRm+5D9DLaM4DQVCKbQ="
   },
   "kscreen": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/kscreen-6.6.3.tar.xz",
-    "hash": "sha256-RfKZkYLu+JmRgSz88IWzaNWAUtIcIqtGMlmYqlHbE9E="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/kscreen-6.6.4.tar.xz",
+    "hash": "sha256-LxI2kawl2n9RZolOut3alhXduvlJ67tsmCkZawYVwlA="
   },
   "kscreenlocker": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/kscreenlocker-6.6.3.tar.xz",
-    "hash": "sha256-9z15OU7N58h+dtTa93e/I8rowZWF8xZqwIqT41luIrM="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/kscreenlocker-6.6.4.tar.xz",
+    "hash": "sha256-xUlSSiC2l5aMu3S3pes9Tr2OGiPylnPlWiW1toWwkrA="
   },
   "ksshaskpass": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/ksshaskpass-6.6.3.tar.xz",
-    "hash": "sha256-8Z+KE1q+cavrVbLQGm/fIHl35bb/dLqVoUm7MnFBGPw="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/ksshaskpass-6.6.4.tar.xz",
+    "hash": "sha256-RvNgbBWRmGCR2bKJxJFRLowFghanHyDM3K0y1bAqQ5M="
   },
   "ksystemstats": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/ksystemstats-6.6.3.tar.xz",
-    "hash": "sha256-1wDWKKwDccnzcwyhHXvVKKsjShAHjozj13//R8+Oi6w="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/ksystemstats-6.6.4.tar.xz",
+    "hash": "sha256-Mb3ynmugvF15DRoEyw+p+Su3/fndjhRv4G7rsmZKe0Q="
   },
   "kwallet-pam": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/kwallet-pam-6.6.3.tar.xz",
-    "hash": "sha256-lloAjYmmT4FhZzxqMsf3HChHPuJxSFZ0O5SazxgpbhY="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/kwallet-pam-6.6.4.tar.xz",
+    "hash": "sha256-cx3vlWVvVRFOalCE5MpyLi6UmdQ/thP0ykAZBKR1c+c="
   },
   "kwayland": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/kwayland-6.6.3.tar.xz",
-    "hash": "sha256-VQKdAMQVtA4HekYVQWY/vKXJbmt04mGVD3SA7Fq7tVU="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/kwayland-6.6.4.tar.xz",
+    "hash": "sha256-dcStZ0Nke0qXN/3a4u3bewhXr77zYua5ZGXM+xfIX4c="
   },
   "kwayland-integration": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/kwayland-integration-6.6.3.tar.xz",
-    "hash": "sha256-6kwUJKzfHUN76Ipv8+4u0FXmINobBd7BpTQEnREbMas="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/kwayland-integration-6.6.4.tar.xz",
+    "hash": "sha256-Yy9admRbtPHNqkDvUHeiO88DzI508HpLVN01xg5mGmU="
   },
   "kwin": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/kwin-6.6.3.tar.xz",
-    "hash": "sha256-YaLg8LGjTzizf4pKx/dxLJdex2P/TiTrsF7BGH5Fjg8="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/kwin-6.6.4.tar.xz",
+    "hash": "sha256-P5Q5dgWAqXfQGNr0s1ti5aFwDe97Icjfv8eJ0hN4160="
   },
   "kwin-x11": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/kwin-x11-6.6.3.tar.xz",
-    "hash": "sha256-op/IADj6RgjNHJylZzTodLC6auZqZJSgeef3OP82zFM="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/kwin-x11-6.6.4.tar.xz",
+    "hash": "sha256-gRBti4n6KpyTQ05BqtwED/LXr7O0aT9COkWFOAaDbpg="
   },
   "kwrited": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/kwrited-6.6.3.tar.xz",
-    "hash": "sha256-fSVFc94pMwvUfLMy3peoJODqI7yrxRbMkXuhaCOkDIA="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/kwrited-6.6.4.tar.xz",
+    "hash": "sha256-IlQ/VuEk52yWZm4WK3DYjZ39r0AA5zL8o//DSi7TYZY="
   },
   "layer-shell-qt": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/layer-shell-qt-6.6.3.tar.xz",
-    "hash": "sha256-CSwC/3DlGj4vhtZX06J4ondFiyla2nTQi0R6BpXsm5o="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/layer-shell-qt-6.6.4.tar.xz",
+    "hash": "sha256-cxr3oiK8Gh6H/ZkwYO2PpRW0s4y8KUBjtwDsh0UeAT8="
   },
   "libkscreen": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/libkscreen-6.6.3.tar.xz",
-    "hash": "sha256-QIEQ/FNCqP4f9D8CZhPgta2U6SXoXBlaJOrBQudP0Xk="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/libkscreen-6.6.4.tar.xz",
+    "hash": "sha256-GPjPZfzHiKcYjXKhfW4PEH4ETgdiPVwBLQY9kB1ntZ0="
   },
   "libksysguard": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/libksysguard-6.6.3.tar.xz",
-    "hash": "sha256-9AYSmaadyePPg8DlTBdHCNjcdIriCNMKBLJ0xVJYbb8="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/libksysguard-6.6.4.tar.xz",
+    "hash": "sha256-ndClqNPxLWU1H6uMEyNl3WXw+ZdtaDFZjOMOu/opGok="
   },
   "libplasma": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/libplasma-6.6.3.tar.xz",
-    "hash": "sha256-gVypn1Xmhyf/7ZCy0KF29iQKIlZFSxCJpafyZqWjd1w="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/libplasma-6.6.4.tar.xz",
+    "hash": "sha256-zH39kLTKuksrTaHrXWx6qiC3K5dw9RHLxDPq3MW45IM="
   },
   "milou": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/milou-6.6.3.tar.xz",
-    "hash": "sha256-kJg0zXxi3oMlWpcJDGhZA+1iRbUL6cFdKZcD2bgi+f0="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/milou-6.6.4.tar.xz",
+    "hash": "sha256-IzBTgxQZJ3d76U6VQqDPg5z4lJKG/wceCDRqqOFaZ3g="
   },
   "ocean-sound-theme": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/ocean-sound-theme-6.6.3.tar.xz",
-    "hash": "sha256-qHlClDN5bmESBulK7XDFBmGKzpv0kqPy/513EIe2+Ag="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/ocean-sound-theme-6.6.4.tar.xz",
+    "hash": "sha256-P20CYE6r+M4IT6R9/6HtHchnKOlw/ZQboFiqUFNItUE="
   },
   "oxygen": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/oxygen-6.6.3.tar.xz",
-    "hash": "sha256-K2IBF0DyjbiXXON+1zP1FOgYD/5IQPgSdr2fmRTXB5w="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/oxygen-6.6.4.tar.xz",
+    "hash": "sha256-1CUi08NBOFg/Oraj2Ad/vHfLh6QTIF/tNanV/u+QCc0="
   },
   "oxygen-sounds": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/oxygen-sounds-6.6.3.tar.xz",
-    "hash": "sha256-xTuVVX4xj3iybuW94RUngfYd/BpEEzbfoyzo3lruW+Q="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/oxygen-sounds-6.6.4.tar.xz",
+    "hash": "sha256-/9Nt/nw9FieTNnjUW2JsTRWhGUCWv2a1FF376HPuEFE="
   },
   "plasma-activities": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-activities-6.6.3.tar.xz",
-    "hash": "sha256-rBUSNjfqBnq2Rs3gkdachPwkdC/XMI5UGL+ZKYq5cXo="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-activities-6.6.4.tar.xz",
+    "hash": "sha256-oZc4IXl8cDF31R5pj4q/2ClHlqk5YxZECxTcqVi7V+U="
   },
   "plasma-activities-stats": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-activities-stats-6.6.3.tar.xz",
-    "hash": "sha256-VmZ7Iw3FKJPD8IaA43pAPSKKUKagsGrQgReSJKfxbRY="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-activities-stats-6.6.4.tar.xz",
+    "hash": "sha256-ixpqk6/uaHbVBQ2HSSeRLzLlLGD/PGe83tR39PfJzUU="
   },
   "plasma-browser-integration": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-browser-integration-6.6.3.tar.xz",
-    "hash": "sha256-FN/Jk/19zXfkH4LThtKmAz5YjunO/+Ac4yp6E/U3IOQ="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-browser-integration-6.6.4.tar.xz",
+    "hash": "sha256-nMx2G2L13tmf5KZ7bininjuH9XlKjQhHe61BuSt9bLg="
   },
   "plasma-desktop": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-desktop-6.6.3.tar.xz",
-    "hash": "sha256-xcAmu1pKKar3mpvAfneHPIUfYl71upTOC3F9pvGLGhg="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-desktop-6.6.4.tar.xz",
+    "hash": "sha256-4tuJknTFLolfCdzs1cUCN0zyTelVsxrrjCcPFx74ETg="
   },
   "plasma-dialer": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-dialer-6.6.3.tar.xz",
-    "hash": "sha256-X7ZLYzUQcOTtcdzKofexz3CBTl2oVxSb9uonTZHF2ps="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-dialer-6.6.4.tar.xz",
+    "hash": "sha256-uhGYJKOPml5N0VLSeYPH8L77H2I3m7ziRDFgXWricPM="
   },
   "plasma-disks": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-disks-6.6.3.tar.xz",
-    "hash": "sha256-fjDSwIE/ip4KA3QHaba04yxSqkPC5TwyFdJ80Bm48e0="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-disks-6.6.4.tar.xz",
+    "hash": "sha256-6IHODKd8MylrQBh4C9YEUaZ39qG0haW7QYSRPgTTzXY="
   },
   "plasma-firewall": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-firewall-6.6.3.tar.xz",
-    "hash": "sha256-3KmsJ997bbwo22lEDXzBwLkiV4FcWqNmRUC4l1ZsDog="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-firewall-6.6.4.tar.xz",
+    "hash": "sha256-XZlovgGK8R2jKgaLvkeKb0KOm+oW2u5kgETeEdmt3qw="
   },
   "plasma-integration": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-integration-6.6.3.tar.xz",
-    "hash": "sha256-MCxbypiMjbR2Nmmy27unV22Uczo8BEFwIT1lzzscMmE="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-integration-6.6.4.tar.xz",
+    "hash": "sha256-oxtmbSqjp6TyOcFB4WymZhf7lDiBB8yu6Oj/HwIFoWw="
   },
   "plasma-keyboard": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-keyboard-6.6.3.tar.xz",
-    "hash": "sha256-/RC6/rE7EGVyDb+O4zQ1TwUJee3eyLKwJfdsbrGhGTw="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-keyboard-6.6.4.tar.xz",
+    "hash": "sha256-DA7DG/YsAShVy2nRN0ubXRucwmOKGzAGA240qCkwLm0="
   },
   "plasma-login-manager": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-login-manager-6.6.3.tar.xz",
-    "hash": "sha256-H8RMY4qxm/eZbODWCMtHUm8CPhguLXzathsElEisvWE="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-login-manager-6.6.4.tar.xz",
+    "hash": "sha256-O0o4OEWQERFal6RWO+IJBwcMrOkbqWedx/pD3O1EzR4="
   },
   "plasma-mobile": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-mobile-6.6.3.tar.xz",
-    "hash": "sha256-mN1yYsmVcyh1pHXsuPYcUV2g5fRC52lwUHHZJn3YIpE="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-mobile-6.6.4.tar.xz",
+    "hash": "sha256-FlrWDooWHqeu401ePfxrahFvGgAwet07o3xcEunxKpY="
   },
   "plasma-nano": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-nano-6.6.3.tar.xz",
-    "hash": "sha256-+yyV2UdHrgCbnZFiFS1BecyTE2AzMuAfWAojtezY+zw="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-nano-6.6.4.tar.xz",
+    "hash": "sha256-SI/UspjtHfR46T8NcBMmPvjYb6/3wt14PqIbsKycTTo="
   },
   "plasma-nm": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-nm-6.6.3.tar.xz",
-    "hash": "sha256-gCN0ydmCfSJ8P19Ez7THp+P+BqWUTbrSn4YE/E4qlJc="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-nm-6.6.4.tar.xz",
+    "hash": "sha256-OSvc9E1cst82NSWCImw/AYyXVGH1eDnzX3ceFY9bPk8="
   },
   "plasma-pa": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-pa-6.6.3.tar.xz",
-    "hash": "sha256-NUmpC6jDIVcPgb/Vc7jdmmPM0y+H1IRTRzOysMg4y0s="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-pa-6.6.4.tar.xz",
+    "hash": "sha256-5wYrhucoAzsRJccR7FuyhdICjGQvl3U0diShYH9pR5M="
   },
   "plasma-sdk": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-sdk-6.6.3.tar.xz",
-    "hash": "sha256-SVPvl4VolHmSquRJITAsjed2+iaeFkTqNmdy3czHLEI="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-sdk-6.6.4.tar.xz",
+    "hash": "sha256-uaRpu8oCUGVsMudUmJqF63H06G42G834Ma8sw7kmYyY="
   },
   "plasma-setup": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-setup-6.6.3.tar.xz",
-    "hash": "sha256-qnKajtycV29gsGQd17INXIGOgevDQWYVuz8+Vd0eB/A="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-setup-6.6.4.tar.xz",
+    "hash": "sha256-ZKPs84VKH+tHO55JDXxWwVUUiznQlaLg7P6qXAaGzjY="
   },
   "plasma-systemmonitor": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-systemmonitor-6.6.3.tar.xz",
-    "hash": "sha256-QRvZGfqSa8bXtEZF9Ua9SLC4KuHz/peZmgVoq9cBnIU="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-systemmonitor-6.6.4.tar.xz",
+    "hash": "sha256-W+DCFKTUjIVggWnAYDxNVodVPJi8G0XHNTvpP2bNixI="
   },
   "plasma-thunderbolt": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-thunderbolt-6.6.3.tar.xz",
-    "hash": "sha256-k4SdlQNvGNg9EYMgCYxqPeNETP3hu/5Fst0HbAG65QI="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-thunderbolt-6.6.4.tar.xz",
+    "hash": "sha256-DQSVgg1dyX+cpiL7RLehwatVXt03zV5uiq9EpZ/oyPU="
   },
   "plasma-vault": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-vault-6.6.3.tar.xz",
-    "hash": "sha256-/13XwyyPKv1EZf7iUCZc0EElIhcIDzmDL3eT7amHm08="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-vault-6.6.4.tar.xz",
+    "hash": "sha256-Z7z52pAhNpr5VbSyXQvPl4kVfGmv/BZAWqhLU5vmmIY="
   },
   "plasma-welcome": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-welcome-6.6.3.tar.xz",
-    "hash": "sha256-e4Wz6biwTSxG+AsrURe6fDuFP5Y8frooYqU5R5C0vNM="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-welcome-6.6.4.tar.xz",
+    "hash": "sha256-8FxTuuMX5IL7sUG7YaithosIqT9iVZnCKJzfsLecH7o="
   },
   "plasma-workspace": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-workspace-6.6.3.tar.xz",
-    "hash": "sha256-GAAUZaAe4pKSo8N+YiBRBu6fefGKqkKullTRYKvxF5A="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-workspace-6.6.4.tar.xz",
+    "hash": "sha256-xopw8zs/Y47MzNUfhCSRzEWrxvFD9crkoUsYC5SoPqI="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma-workspace-wallpapers-6.6.3.tar.xz",
-    "hash": "sha256-c4VK9xKXB6dfixMe39QsRAQQuPIZurthczFKIszpFd0="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma-workspace-wallpapers-6.6.4.tar.xz",
+    "hash": "sha256-USzxyalEDaX5tJFeUVp9TrUwuznaGzIYSNjVz7NE0a0="
   },
   "plasma5support": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plasma5support-6.6.3.tar.xz",
-    "hash": "sha256-f3ZIJu+JZ5kOtC2jY2u/3SnIXjko7rkXuNj+1Ld/cww="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plasma5support-6.6.4.tar.xz",
+    "hash": "sha256-MLTB8XuO8p5P9Rl0hpDMJUW7th1xs7yRsd3u6YH5T9g="
   },
   "plymouth-kcm": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/plymouth-kcm-6.6.3.tar.xz",
-    "hash": "sha256-l0jlD4vI3hNW79ZmW7ThTBxQl6W88DXPWikj8kS9eZE="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/plymouth-kcm-6.6.4.tar.xz",
+    "hash": "sha256-6fzpEelurBTTebM26Jw+GFOms1Da3oZdFMFLdpcE/70="
   },
   "polkit-kde-agent-1": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/polkit-kde-agent-1-6.6.3.tar.xz",
-    "hash": "sha256-MYlHHevgej93nvskep2xwVYYzXDzf8Ng54B49A1VB6Q="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/polkit-kde-agent-1-6.6.4.tar.xz",
+    "hash": "sha256-WjlE4ZZYy/+dj8SxUlLKGUfGrK2cQXItS8BfnOjW8iY="
   },
   "powerdevil": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/powerdevil-6.6.3.tar.xz",
-    "hash": "sha256-c+m4Xb+XkfzyLAHWezzwJOI/6hcEdvCf+P2RtANEgOk="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/powerdevil-6.6.4.tar.xz",
+    "hash": "sha256-hSNOHIQC6RnzPIWSr3HqPIvhxM2TwiwJtLizhGfdvwU="
   },
   "print-manager": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/print-manager-6.6.3.tar.xz",
-    "hash": "sha256-aG/P9CjCvlcRTRTD50Ep8+NeTEV8vK03IZUVRzxbYhs="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/print-manager-6.6.4.tar.xz",
+    "hash": "sha256-7ESCLdKy7PXybDb5pG1cuz7gHQt1ygoq2V+YpT2Tzm4="
   },
   "qqc2-breeze-style": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/qqc2-breeze-style-6.6.3.tar.xz",
-    "hash": "sha256-vFhkcm/N8PPIHLvJeqTVMnzP3YamIbR1zlzT4q1sQ0g="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/qqc2-breeze-style-6.6.4.tar.xz",
+    "hash": "sha256-JOVKG3L19tL1pfQcTjMcj4Mk8S/d9rIA0uBOo3jkYTI="
   },
   "sddm-kcm": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/sddm-kcm-6.6.3.tar.xz",
-    "hash": "sha256-MOnIXLPxzC9xHtWUbkTv1a6lJYxYK72dDxB+VIQdqq8="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/sddm-kcm-6.6.4.tar.xz",
+    "hash": "sha256-s4xgGGxKgQiT31VOlKy7Why8bE+LpXqs1CGQ3He1d8k="
   },
   "spacebar": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/spacebar-6.6.3.tar.xz",
-    "hash": "sha256-f4HKKPGp5jnokPkonzaawG1WvtAgYxkyvrrPosYoDtk="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/spacebar-6.6.4.tar.xz",
+    "hash": "sha256-aJQ2gdvQ2mmh+Lf83ISnX2R1QGrqlMQe0aoJI4xMEQo="
   },
   "spectacle": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/spectacle-6.6.3.tar.xz",
-    "hash": "sha256-vs6v+uBhZ2IVWCInIIuKKenc4WiUgLqG527Ir6D+8T0="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/spectacle-6.6.4.tar.xz",
+    "hash": "sha256-Hm1m86RzHGNfar0UTxuwAicbEmJsyzjobwTnnH4a0uY="
   },
   "systemsettings": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/systemsettings-6.6.3.tar.xz",
-    "hash": "sha256-mZdKGSLJ47POioR5lG5vSMKPLqhgo7h2PHv8NecS4VE="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/systemsettings-6.6.4.tar.xz",
+    "hash": "sha256-GNKqtC8/POF8XmNiOMLXoZCBUvIgP1IdbYRBU30+3wQ="
   },
   "wacomtablet": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/wacomtablet-6.6.3.tar.xz",
-    "hash": "sha256-dOnG2vqFJYyZMj3VM4ZTqJkDezM/WskcDfTEI0DqerM="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/wacomtablet-6.6.4.tar.xz",
+    "hash": "sha256-APd+JAwiWUcG4b6ygqsPVEf0IteoMO+mQLeThoAkPJo="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.6.3",
-    "url": "mirror://kde/stable/plasma/6.6.3/xdg-desktop-portal-kde-6.6.3.tar.xz",
-    "hash": "sha256-2bXDlZa0A55RfIoEu2wvquf3xNmYVXVv2vuUF/4/+/0="
+    "version": "6.6.4",
+    "url": "mirror://kde/stable/plasma/6.6.4/xdg-desktop-portal-kde-6.6.4.tar.xz",
+    "hash": "sha256-2ZvcI2q/yuSXcn1eSOe7zGJkFwDvsN8oSv7yIe+HhRg="
   }
 }
\ No newline at end of file
diff --git a/pkgs/kde/plasma/kwin/default.nix b/pkgs/kde/plasma/kwin/default.nix
index 822390802dc8..140b98923d03 100644
--- a/pkgs/kde/plasma/kwin/default.nix
+++ b/pkgs/kde/plasma/kwin/default.nix
@@ -27,13 +27,6 @@ mkKdeDerivation {
     ./0003-plugins-qpa-allow-using-nixos-wrapper.patch
     ./0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
     ./0001-Lower-CAP_SYS_NICE-from-the-ambient-set.patch
-
-    # backport fix for AMDGPU display corruption
-    # FIXME: remove in next update
-    (fetchpatch {
-      url = "https://invent.kde.org/plasma/kwin/-/commit/bc2efa2f0e848ff0a621377cfe1141294c91b1bf.diff";
-      hash = "sha256-eLrwHCKRgFimUMhIibQPEv5NAOo0GlSxY7TbtIa2/eY=";
-    })
   ];
 
   postPatch = ''
