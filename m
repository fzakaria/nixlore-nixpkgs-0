From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages: Plasma 6.4.4 -> 6.4.5
Date: Tue, 09 Sep 2025 10:42:56 +0000
Message-ID: <441425.patch.904c5e4792fd@nixpkgs.nixlore.dev>
In-Reply-To: <441425@nixpkgs.nixlore.dev>
References: <441425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441425/commits/904c5e4792fd0f82a3bd083366f4942c1570738f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json | 414 ++++++++++++-------------
 pkgs/kde/plasma/kwin/default.nix       |   8 -
 2 files changed, 207 insertions(+), 215 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index db61eb42a889..876d9609b9bc 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,347 +1,347 @@
 {
   "aurorae": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/aurorae-6.4.4.tar.xz",
-    "hash": "sha256-s1indXcgUuRrSXjGOtdlmWykYArw2xGJJgEp/ZHeZYk="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/aurorae-6.4.5.tar.xz",
+    "hash": "sha256-MYPuvEdtZ2N0FUnGvQB8ZQZJkT1kjMr6MDZpCC2L83g="
   },
   "bluedevil": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/bluedevil-6.4.4.tar.xz",
-    "hash": "sha256-fl04anxCobTvAOeUacj0cwCUTJxCAjZH8u/ToS7MMXU="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/bluedevil-6.4.5.tar.xz",
+    "hash": "sha256-+zoHx56pgM1V+SrQO4zrJZX9ehjXD2/SxNnjU4qE1x4="
   },
   "breeze": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/breeze-6.4.4.tar.xz",
-    "hash": "sha256-MHz8tVBb03bZWbNk9SMcrEooCvk4qTjOOk47ep9x9w0="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/breeze-6.4.5.tar.xz",
+    "hash": "sha256-3LhDPTmVEVRpWPTIwaj65e0i8qaY8FOWjUEO51vW2LQ="
   },
   "breeze-grub": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/breeze-grub-6.4.4.tar.xz",
-    "hash": "sha256-vaJzZ739I/lVwtcqxlTrzrBys8joYrR4da8USCVDt4o="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/breeze-grub-6.4.5.tar.xz",
+    "hash": "sha256-ToJe6Vg3k/11W0E6R8QTpfnNFBKBL3tGrO7t5TgwZGs="
   },
   "breeze-gtk": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/breeze-gtk-6.4.4.tar.xz",
-    "hash": "sha256-s1PLHFw2zHSTyy0Bi3zFBo+kdyNFeB+B1fgQjPVLTj8="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/breeze-gtk-6.4.5.tar.xz",
+    "hash": "sha256-dx6IyhlCGkcvX0I1+ye6JYi36iZ+jyZH5eIxw1HwOpg="
   },
   "breeze-plymouth": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/breeze-plymouth-6.4.4.tar.xz",
-    "hash": "sha256-Tg9Hug8eolxpj8ysvScK9gAtvVRcvyuR923yz6UNSIQ="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/breeze-plymouth-6.4.5.tar.xz",
+    "hash": "sha256-DhuDkj8JOCHd72/VsRtW2wVxtBCfTyYCFIAfscbfcAQ="
   },
   "discover": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/discover-6.4.4.tar.xz",
-    "hash": "sha256-uuoZ+ts97o6VFqQCqjvBbx3V9Lfb5GpuzQYXxQiELpY="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/discover-6.4.5.tar.xz",
+    "hash": "sha256-kgjU43rSrkzR2nzTsB7eYQcaE4mOxMFO3/6YO5cvhXY="
   },
   "drkonqi": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/drkonqi-6.4.4.tar.xz",
-    "hash": "sha256-Kh10mZguv9XG9vqccw20SAmM0tlbikjGGpB8e7neIUc="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/drkonqi-6.4.5.tar.xz",
+    "hash": "sha256-63ydNHXvQpiiotmKivIysvtw7kqnHE9R3RYVMXC7E7I="
   },
   "flatpak-kcm": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/flatpak-kcm-6.4.4.tar.xz",
-    "hash": "sha256-tKxfTGTi3NgLYQscq0L10cyWu8vBSqPjZrJXQHOHyPg="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/flatpak-kcm-6.4.5.tar.xz",
+    "hash": "sha256-PxhYcHEkMFvCMYbzNLuvY8WivC2Jder/EnTUAuYRuLE="
   },
   "kactivitymanagerd": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/kactivitymanagerd-6.4.4.tar.xz",
-    "hash": "sha256-OPJNlSmBBJXbGi0PECqJiF0igT8TH7ZFO3nYmL/L4qQ="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/kactivitymanagerd-6.4.5.tar.xz",
+    "hash": "sha256-3lJRi5Ab7rWKYycxb82jRbNVIwVVbIWhxLETP5q3pCQ="
   },
   "kde-cli-tools": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/kde-cli-tools-6.4.4.tar.xz",
-    "hash": "sha256-HNHiHKzBxz9KJdXpjz++hCW6jy+qE+Sq2DAwy/Ifz0w="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/kde-cli-tools-6.4.5.tar.xz",
+    "hash": "sha256-PMMnRw79Y85nmPMQACNGdNaUmHLIVxwHLcsjlWoneyY="
   },
   "kde-gtk-config": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/kde-gtk-config-6.4.4.tar.xz",
-    "hash": "sha256-1UlX0CJAqROT8aFMPZKas4WVTbqbMV7PVK95RFpo4lo="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/kde-gtk-config-6.4.5.tar.xz",
+    "hash": "sha256-96gcHv1Tm2CMxkCpmf2xhLu4PPyWANQH0aTzMsOIDsI="
   },
   "kdecoration": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/kdecoration-6.4.4.tar.xz",
-    "hash": "sha256-oCrHHqjuetarNFePG1DzK5E0egWpMs/FCyU3Kcyt7m8="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/kdecoration-6.4.5.tar.xz",
+    "hash": "sha256-+dPsQlbPcSWjsLwIx3N69xUjXVwitpuil5e7BsXvSkw="
   },
   "kdeplasma-addons": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/kdeplasma-addons-6.4.4.tar.xz",
-    "hash": "sha256-FWGjHECS0LaXrpXU/FG4LexwATEU0m4Lach48X1ltPg="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/kdeplasma-addons-6.4.5.tar.xz",
+    "hash": "sha256-S9vcKJK79iEcO+bAIXf3/9zhCrFUbYEaS1kCQZK3e84="
   },
   "kgamma": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/kgamma-6.4.4.tar.xz",
-    "hash": "sha256-G8dSQV1HEVgPSD93SmLYlZWDaGuTsWRISonX1VcTNKY="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/kgamma-6.4.5.tar.xz",
+    "hash": "sha256-mW69YL9QgkjtwpPZ7J2kybg4s/sbzNgqTbMFnvJ6uxY="
   },
   "kglobalacceld": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/kglobalacceld-6.4.4.tar.xz",
-    "hash": "sha256-ifcrv7UgsNyN/Gy8gb3Pzzt0IXVRs8qB0LltnTWgm88="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/kglobalacceld-6.4.5.tar.xz",
+    "hash": "sha256-pxLR96hpYCkv62l5/iyS8ufVz7zRB/Tv45eeGkwyzXM="
   },
   "kinfocenter": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/kinfocenter-6.4.4.tar.xz",
-    "hash": "sha256-J2KfKHxDYePxJ9qsOPAdCrsjNVym2jgi9BizmL8OoLE="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/kinfocenter-6.4.5.tar.xz",
+    "hash": "sha256-bCeofeJPbF6dvYDNemGLVMHSiRRmWBz8CZoCP9BxZgs="
   },
   "kmenuedit": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/kmenuedit-6.4.4.tar.xz",
-    "hash": "sha256-Kvdx3+3DNKqqwJdtZr+cjI6DADCtbSoyiza+RLvJ7sk="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/kmenuedit-6.4.5.tar.xz",
+    "hash": "sha256-YQ8HzTomwWGOKnwxzpARsos68N9dpl6wEAp+jwjIlC8="
   },
   "kpipewire": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/kpipewire-6.4.4.tar.xz",
-    "hash": "sha256-CX+ZcVgMx8472J5zztdgbjl4NHvUQTHWdE/gLYobPqY="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/kpipewire-6.4.5.tar.xz",
+    "hash": "sha256-0KcEpqAw7bW09da5nDK8TkbhpqtSff3pCJ4RCUtrGpI="
   },
   "krdp": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/krdp-6.4.4.tar.xz",
-    "hash": "sha256-Io2GMP8uFPqJmtYR0YZTmfnmEoU4+d+RJzqzlo987IQ="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/krdp-6.4.5.tar.xz",
+    "hash": "sha256-OBwsAl22ti0tcWVVgsTJJyrgTUIlrqX4oDB2Gb+ZCkU="
   },
   "kscreen": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/kscreen-6.4.4.tar.xz",
-    "hash": "sha256-WJDSRhSsb5PMl5ZPnKixvvlewUUIQI3IfzkE0Ds6+HY="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/kscreen-6.4.5.tar.xz",
+    "hash": "sha256-uSvegjix5/PWUhzEsbqLumAEemT/8SmyAR3/X/NDEDc="
   },
   "kscreenlocker": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/kscreenlocker-6.4.4.tar.xz",
-    "hash": "sha256-XMHdI74yXx3c8AVVbwrBQHd4lSSqCz4eg7l/931JMqg="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/kscreenlocker-6.4.5.tar.xz",
+    "hash": "sha256-+sT51T1jy5sG6Q/rgsKPRxlx0V3v1KBoux59KIa3CQ0="
   },
   "ksshaskpass": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/ksshaskpass-6.4.4.tar.xz",
-    "hash": "sha256-q0e5S2Ak+rFIyaeo+MRAOoHt6pbqu7DV+AWhIPxd8jA="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/ksshaskpass-6.4.5.tar.xz",
+    "hash": "sha256-Wy2hGTcHnGGRl1XD1V/5v8W/l+0dvwgLQ8DCr1DjVNo="
   },
   "ksystemstats": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/ksystemstats-6.4.4.tar.xz",
-    "hash": "sha256-mjp00s6iB33YdTPche3+ARtvb8LvGrCgo11VAxlFRmc="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/ksystemstats-6.4.5.tar.xz",
+    "hash": "sha256-cVsojzmr/ZDKgltPo8OHRenuHLvH9JW6FH1+++BKSdI="
   },
   "kwallet-pam": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/kwallet-pam-6.4.4.tar.xz",
-    "hash": "sha256-5GT5vHOk2ytZPRsZ4eiu44XRVVE+WLaxFHD6eMUu+8E="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/kwallet-pam-6.4.5.tar.xz",
+    "hash": "sha256-j/vxzELemqMq/JncxdwEgvGWcUVBbwVEmx5ye1WxNz4="
   },
   "kwayland": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/kwayland-6.4.4.tar.xz",
-    "hash": "sha256-9FiuftERjhohZaNzeMjODp//gNGkz+hiF/Bs8kykn5s="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/kwayland-6.4.5.tar.xz",
+    "hash": "sha256-C4ddnnzFusTZfTRD/0MRUz4Nja1AGvEkTUdYpfpUKPM="
   },
   "kwayland-integration": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/kwayland-integration-6.4.4.tar.xz",
-    "hash": "sha256-0AmwuPDaV2B4gPVtSOmXtry9QUCWrTGk8s0733fUSGk="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/kwayland-integration-6.4.5.tar.xz",
+    "hash": "sha256-/SvWMFN2O703DJ5XggWDMK1zoUJBt6bj4bjSQwPe1QM="
   },
   "kwin": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/kwin-6.4.4.tar.xz",
-    "hash": "sha256-sHQqEhM7BSUZy1rwkTIRTr9NlrROMgAVzA0tC/BV2uY="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/kwin-6.4.5.tar.xz",
+    "hash": "sha256-3s8ct5EnwoXH7ado5/9Pl8cvMUc1yCaFdY8LlWrBUfc="
   },
   "kwin-x11": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/kwin-x11-6.4.4.tar.xz",
-    "hash": "sha256-mH4gfC8qtg5RQhtYRsoD5p74dawgaYAi9ei90eEFXtk="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/kwin-x11-6.4.5.tar.xz",
+    "hash": "sha256-zqkYeUZ6/fosrw7G3XJW6ueN76lwzcmpR/79hdQXrLE="
   },
   "kwrited": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/kwrited-6.4.4.tar.xz",
-    "hash": "sha256-DhWtJaXWsIVq3YfkY2B/7yCaEYT9E/hl45joFz7Dw1E="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/kwrited-6.4.5.tar.xz",
+    "hash": "sha256-Q0uDsRWkgPVCyX1RnCfy613U0zPPvdoo7ZlIE4kqANE="
   },
   "layer-shell-qt": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/layer-shell-qt-6.4.4.tar.xz",
-    "hash": "sha256-hLMaPnOxUPphH7URUJh2AO3dDtxXiIjpU+f9N/VQZD0="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/layer-shell-qt-6.4.5.tar.xz",
+    "hash": "sha256-72uq4iEU8DiviQKfPwB17inDuR/UkQCCjEw6MuFJbpU="
   },
   "libkscreen": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/libkscreen-6.4.4.tar.xz",
-    "hash": "sha256-3J/ueoM0wktPlMM9nzGwk8E82Pt94GMU6O36OijKtPY="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/libkscreen-6.4.5.tar.xz",
+    "hash": "sha256-aNJuJ2VrRQ8Vp49EeExQoiA05XwU+WpAIBnVK8Wz4rQ="
   },
   "libksysguard": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/libksysguard-6.4.4.tar.xz",
-    "hash": "sha256-8S/S4R0tUE1XVWy1IKRC7ZZg9Zx9Sx+7sXvuAuug+y8="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/libksysguard-6.4.5.tar.xz",
+    "hash": "sha256-x8+M0vCh5RkgHcYoifETWWeoUPkywlL9Juo9iMZWSg8="
   },
   "libplasma": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/libplasma-6.4.4.tar.xz",
-    "hash": "sha256-qw9LQmgpgh4Kv0eQUvMmpc4Bw7YE6JDJ95lJw+tf3r4="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/libplasma-6.4.5.tar.xz",
+    "hash": "sha256-lFtsVM/sVggPa1WGToKncCCW1oK+zx/Ul513pACcQSQ="
   },
   "milou": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/milou-6.4.4.tar.xz",
-    "hash": "sha256-pkTlllszwg+CzlFmD6O3wtQYELBozyH3dliCTLPqax4="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/milou-6.4.5.tar.xz",
+    "hash": "sha256-Dq7sigWvw6lvag7vyaBF9JrOi+IBvI9X4e2BM82qEA0="
   },
   "ocean-sound-theme": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/ocean-sound-theme-6.4.4.tar.xz",
-    "hash": "sha256-3dh8kCGUel7/BuL5JWa52B/gbqREQwdF6JbWR5lON+s="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/ocean-sound-theme-6.4.5.tar.xz",
+    "hash": "sha256-X140kY7Gn0TBAh2lJg4aXWVkNkYMn+AaXUiEkTAW+iU="
   },
   "oxygen": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/oxygen-6.4.4.tar.xz",
-    "hash": "sha256-fwRa+p0yHob82oFAN7v5kf5M/+NLPNSMcGeNt0BvKPs="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/oxygen-6.4.5.tar.xz",
+    "hash": "sha256-nBijOiJWC9xQS9HN1t054JGDjGC1R6zsAMUb2KEz62M="
   },
   "oxygen-sounds": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/oxygen-sounds-6.4.4.tar.xz",
-    "hash": "sha256-URsNino3dnfCwP032NTQmdr7f8dMNKL6Hau8MnyMU5E="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/oxygen-sounds-6.4.5.tar.xz",
+    "hash": "sha256-HQ+p+HIgXsjSvv5bwCnIsaDQ5UyLOhkHZTItiXeFIis="
   },
   "plasma-activities": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-activities-6.4.4.tar.xz",
-    "hash": "sha256-q4EKpZTtM4b2qFZHBeoqRsxi7DZ94gOWJeAw9q+VX+g="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-activities-6.4.5.tar.xz",
+    "hash": "sha256-MK0jhG6Xvzwu1tOvJd4K4dmB6ocWCEkvzBYVXv0MgWk="
   },
   "plasma-activities-stats": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-activities-stats-6.4.4.tar.xz",
-    "hash": "sha256-3UOJlhewzA6SehO/uIFGt2H3OQwfulaOLkUi8H8PWQE="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-activities-stats-6.4.5.tar.xz",
+    "hash": "sha256-NcZPckwFUPmWd/YTSEnez3a+R5cSEMqUGFguo4tIDDA="
   },
   "plasma-browser-integration": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-browser-integration-6.4.4.tar.xz",
-    "hash": "sha256-791bm/Gs++Fu3LMbApx/kbIGFlmLv8aglZ/v1pi2OM8="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-browser-integration-6.4.5.tar.xz",
+    "hash": "sha256-rZL07B4x2f3Fe1F73C5awQfGLAIJCtN1Ke7N7myvnYs="
   },
   "plasma-desktop": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-desktop-6.4.4.tar.xz",
-    "hash": "sha256-TXC5v5n1mzvep7gkCgt9+AO9FsCunMU0yjYXqfnFQBM="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-desktop-6.4.5.tar.xz",
+    "hash": "sha256-dVLkx8fMv1t3VnJruaqr00RjCXeq8T9fMFtEd8qhe7c="
   },
   "plasma-dialer": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-dialer-6.4.4.tar.xz",
-    "hash": "sha256-7sOd2HuID9kqma1QNO3fNuqTLWerfRFMAiHB3tw1mZ8="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-dialer-6.4.5.tar.xz",
+    "hash": "sha256-o5sUqDi+BNZeVOuD31hAPhj8EVBjeTXTdGZX4nyY/qg="
   },
   "plasma-disks": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-disks-6.4.4.tar.xz",
-    "hash": "sha256-OPmEJh+4SwPnw33fi1+5yzRkTnFKa1R8FHcapUWL+qA="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-disks-6.4.5.tar.xz",
+    "hash": "sha256-gBfHSfvIUKE9EdWzU0P4UZStQnagHMBTEd1pgo9R/vM="
   },
   "plasma-firewall": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-firewall-6.4.4.tar.xz",
-    "hash": "sha256-a3spBD2LCXnamfku1/nbkHS42kLQJcPtSX8t+GKJiEI="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-firewall-6.4.5.tar.xz",
+    "hash": "sha256-hcjyic4DkNVgyZ/Z9KXFC8n6tvfQQ/WqMQuFIpsdg0w="
   },
   "plasma-integration": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-integration-6.4.4.tar.xz",
-    "hash": "sha256-DThP+VKNf+f9R00BAIslaAbgxs8OeczIHzSgjbxEmy8="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-integration-6.4.5.tar.xz",
+    "hash": "sha256-w+Jx3h+ibIgzRAtpzKxejAlKheR0K/Jvl7y3yqjBeyw="
   },
   "plasma-mobile": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-mobile-6.4.4.tar.xz",
-    "hash": "sha256-hIHKY6k1dfpEMki+C4bgU29EUlOEec3fps+Vjg+REvE="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-mobile-6.4.5.tar.xz",
+    "hash": "sha256-pzz42tiaKEPfQS85X6HcaU4AHM4tZxrsJufoIXT7i+U="
   },
   "plasma-nano": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-nano-6.4.4.tar.xz",
-    "hash": "sha256-z9jfL52CNYJHxK5+uXrNWFUy+usmtRpeTbkM2F56Gi4="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-nano-6.4.5.tar.xz",
+    "hash": "sha256-xPMVP0/ao++XwXX+qW6RRyjqNr8ron5ojZkMCA+2wmE="
   },
   "plasma-nm": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-nm-6.4.4.tar.xz",
-    "hash": "sha256-hQY40fTMOwoQEvBJr14SA+9Xoe8fwh5Qgsgr3xO8tlc="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-nm-6.4.5.tar.xz",
+    "hash": "sha256-Sn0ilmiOlZfu3kRN5v5lSBMe1pE2puHEqt76D0oBXRY="
   },
   "plasma-pa": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-pa-6.4.4.tar.xz",
-    "hash": "sha256-Lhi7KEocugfkOxmuehkrV0qu+UvGNddR0esh/NVpyoo="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-pa-6.4.5.tar.xz",
+    "hash": "sha256-FMK6z/DwHAtSjXtxtQYsaLKXK7QVtcJzh901zuREGxo="
   },
   "plasma-sdk": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-sdk-6.4.4.tar.xz",
-    "hash": "sha256-8Qx67J8qJrb4oE0+oeEeiFG685GP2TobfO8H+TWkCWw="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-sdk-6.4.5.tar.xz",
+    "hash": "sha256-VjLavtw/dRBtFdPW+lBmpb6drPh6IkxH+v6CrBHP278="
   },
   "plasma-systemmonitor": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-systemmonitor-6.4.4.tar.xz",
-    "hash": "sha256-ydSifvk/HsKamxgcVtvxbOgaoaatMMg3/5h8NVKIjng="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-systemmonitor-6.4.5.tar.xz",
+    "hash": "sha256-MXtlI0eq6PmNSWF4GSv93FEn3mariLUa1yyK8flqTD0="
   },
   "plasma-thunderbolt": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-thunderbolt-6.4.4.tar.xz",
-    "hash": "sha256-0Th/uTg03s+yfHFuVi3kr2sKk2fScp9BMiaIQielOeY="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-thunderbolt-6.4.5.tar.xz",
+    "hash": "sha256-fB0EOVuEo2h8Q9lASlfaidZNahNmcQe7wkOmHZ8GXzU="
   },
   "plasma-vault": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-vault-6.4.4.tar.xz",
-    "hash": "sha256-LYQ7HjfLQbCZx0FCrQ10aUL9tEcYbT43LKa3o7BRvIE="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-vault-6.4.5.tar.xz",
+    "hash": "sha256-OlEFvplfCSMUUDiGfqb8/kWoLpU37vWoVkPbJP/vcPU="
   },
   "plasma-welcome": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-welcome-6.4.4.tar.xz",
-    "hash": "sha256-MJ4bDY0WSRJ2sAZXwkGXxiAMKjJCw/UwoiMHaJtdI7E="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-welcome-6.4.5.tar.xz",
+    "hash": "sha256-V867V7XVKCY6nZBtsljjaNzNhCUa6SRKwHviC1n+1gk="
   },
   "plasma-workspace": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-workspace-6.4.4.tar.xz",
-    "hash": "sha256-3lO07vaItZt8VgkEhdQef4vj07mfHPE1in0/TanuvLI="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-workspace-6.4.5.tar.xz",
+    "hash": "sha256-GZmevzV09TkUW6cHQBm4jVHyypUtEhOU2vavLmMpEPs="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma-workspace-wallpapers-6.4.4.tar.xz",
-    "hash": "sha256-4gOTLW0h81CecDOvBRxK7ck5s2TzkhDJsqqY9PzKOyk="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma-workspace-wallpapers-6.4.5.tar.xz",
+    "hash": "sha256-tDs9MXcS0MTruegAFiRON4LlsHlXV21qAwSQegfAj78="
   },
   "plasma5support": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plasma5support-6.4.4.tar.xz",
-    "hash": "sha256-BmwEVhSbrK1t/ZnrNng/th8ZGN+RudcP9K6sVuPUO/U="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plasma5support-6.4.5.tar.xz",
+    "hash": "sha256-rP37yC+OOve9NdUUsePLtdq6jae6eQzsto+SWg9N+UI="
   },
   "plymouth-kcm": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/plymouth-kcm-6.4.4.tar.xz",
-    "hash": "sha256-StibT2JXxAAsH7mJ4F/dlZp6Ur4u6HzArJ6wKddPUYM="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/plymouth-kcm-6.4.5.tar.xz",
+    "hash": "sha256-K1fR9OJddp7ycA4427pV/np4xuyhP+6SWHWxoo4R5Hs="
   },
   "polkit-kde-agent-1": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/polkit-kde-agent-1-6.4.4.tar.xz",
-    "hash": "sha256-LCGPTmb1+TO5zdDGiG9TYlor9/HI32S7SFg1rnKHfj0="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/polkit-kde-agent-1-6.4.5.tar.xz",
+    "hash": "sha256-W113FmD1IJKVplr9yz4RfBzJzXwYk9DJtorQxTEwgwE="
   },
   "powerdevil": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/powerdevil-6.4.4.tar.xz",
-    "hash": "sha256-yq8LTcZUfJSQ9Jn0a6PN51DY9NOTd2of/2UrG+mBACg="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/powerdevil-6.4.5.tar.xz",
+    "hash": "sha256-qo6cbzO4rtTtrpycQ4MJZu1O7C+0N88hAjFQvfvYLkg="
   },
   "print-manager": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/print-manager-6.4.4.tar.xz",
-    "hash": "sha256-I9qqipOb24kEdXb54kRho9Fu/YpFVuTR8Ozldtwu958="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/print-manager-6.4.5.tar.xz",
+    "hash": "sha256-4jj9ApLRCsi1xRS9LOC5GNXVsZZsZpUyhb62bhOiQso="
   },
   "qqc2-breeze-style": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/qqc2-breeze-style-6.4.4.tar.xz",
-    "hash": "sha256-+3PoWNB58KKS7VcVWPLNJe9+g8vs0V9i9XiVQMOwlRw="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/qqc2-breeze-style-6.4.5.tar.xz",
+    "hash": "sha256-3zV16UPdGEbAeOSnDkV7CHeCDlqpn/XyeEMw8MlwN/8="
   },
   "sddm-kcm": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/sddm-kcm-6.4.4.tar.xz",
-    "hash": "sha256-gzZsTVgELRwJk9jjGXwZwzp+7czeZCJjomgStcSxa/s="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/sddm-kcm-6.4.5.tar.xz",
+    "hash": "sha256-BFI/OCv86SWcRzxX2kRyvk+vkvmLbtQKskq2Y6M3ya0="
   },
   "spacebar": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/spacebar-6.4.4.tar.xz",
-    "hash": "sha256-BZt7CqgXZ2RiKvmBN9xkKdY/qWWHQlbW3/0yFGfWGjE="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/spacebar-6.4.5.tar.xz",
+    "hash": "sha256-y9Kj7g9wXxP4tC3HcA+5K++4jQT37jZ57qJNwWxPieA="
   },
   "spectacle": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/spectacle-6.4.4.tar.xz",
-    "hash": "sha256-kQinOcGsxDsj4KaqF7pBlKVkqxVIxohzKMdqBzvz03M="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/spectacle-6.4.5.tar.xz",
+    "hash": "sha256-QqVvBZPAxce2YQiO9ubjKg6iSDVPu/20og86IbpVQOc="
   },
   "systemsettings": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/systemsettings-6.4.4.tar.xz",
-    "hash": "sha256-axR4i/GTl/WPAjHLnM1XwyGMpxr9LZ8cdFWB4T+ld0g="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/systemsettings-6.4.5.tar.xz",
+    "hash": "sha256-kNfwl/GnekAAdiJM26RblMcdD+xD79Ltc3BH8v8quo8="
   },
   "wacomtablet": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/wacomtablet-6.4.4.tar.xz",
-    "hash": "sha256-ecPWsqxzDeCr7EbbJyv8sHqJo4KkmBvT085JTWJfVGk="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/wacomtablet-6.4.5.tar.xz",
+    "hash": "sha256-4MdcwKW9KTQfcFzFA/eP3Ul2yxWolBvrt3RIs2iCZyg="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.4.4",
-    "url": "mirror://kde/stable/plasma/6.4.4/xdg-desktop-portal-kde-6.4.4.tar.xz",
-    "hash": "sha256-3NUBsRp4XAsPCzC/HQm6Eg2DiFJ2hBxH/u1R134UQKU="
+    "version": "6.4.5",
+    "url": "mirror://kde/stable/plasma/6.4.5/xdg-desktop-portal-kde-6.4.5.tar.xz",
+    "hash": "sha256-n+BPBIK78yYIg2nANde29APbDAaupZNEQqd4h5ntzuI="
   }
 }
\ No newline at end of file
diff --git a/pkgs/kde/plasma/kwin/default.nix b/pkgs/kde/plasma/kwin/default.nix
index 9bd9686130bb..94a7ded1cf43 100644
--- a/pkgs/kde/plasma/kwin/default.nix
+++ b/pkgs/kde/plasma/kwin/default.nix
@@ -26,14 +26,6 @@ mkKdeDerivation {
     ./0003-plugins-qpa-allow-using-nixos-wrapper.patch
     ./0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
     ./0001-Lower-CAP_SYS_NICE-from-the-ambient-set.patch
-
-    # Backport fix for very annoying flickering on AMD GPUs
-    # when animating brightness changes.
-    # FIXME: remove in 6.4.5
-    (fetchpatch {
-      url = "https://invent.kde.org/plasma/kwin/-/commit/7d36003cb073ed2ad48b2743883db993106c347a.patch";
-      hash = "sha256-x+GVRU1CIne1TsGJsk2+JbWJi/wuDOFiABXuqgDD9bs=";
-    })
   ];
 
   postPatch = ''
