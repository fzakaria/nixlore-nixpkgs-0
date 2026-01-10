From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Frameworks 6.21 -> 6.22
Date: Sat, 10 Jan 2026 11:47:03 +0000
Message-ID: <478711.patch.e0c0d6bdbb97@nixpkgs.nixlore.dev>
In-Reply-To: <478711@nixpkgs.nixlore.dev>
References: <478711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478711/commits/e0c0d6bdbb97648decf4013c60b695cdcfaa4c0c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kirigami/default.nix   |  11 -
 pkgs/kde/generated/sources/frameworks.json | 432 ++++++++++-----------
 2 files changed, 216 insertions(+), 227 deletions(-)

diff --git a/pkgs/kde/frameworks/kirigami/default.nix b/pkgs/kde/frameworks/kirigami/default.nix
index 182146da06cf..44158c19a1f4 100644
--- a/pkgs/kde/frameworks/kirigami/default.nix
+++ b/pkgs/kde/frameworks/kirigami/default.nix
@@ -20,17 +20,6 @@ let
 
     patches = [
       ./rb-templates.patch
-
-      # Fix rendering issues in some applications
-      # FIXME: remove in next update
-      (fetchpatch {
-        url = "https://invent.kde.org/frameworks/kirigami/-/commit/19127672cd812d177192cf84da4107f9abed2934.diff";
-        hash = "sha256-dh1OwMTksbVTEsEDw4vfBarR3fyBaulQa8SSHsddht0=";
-      })
-      (fetchpatch {
-        url = "https://invent.kde.org/frameworks/kirigami/-/commit/d13c1cb97313947f7f0e43f54585a83286604370.diff";
-        hash = "sha256-xAm08K1slaUhHT1aPl8n9Hz0EMlAlVSRYA0iHRhH36c=";
-      })
     ];
 
     extraNativeBuildInputs = [
diff --git a/pkgs/kde/generated/sources/frameworks.json b/pkgs/kde/generated/sources/frameworks.json
index 735ca212560f..9662006aaaf3 100644
--- a/pkgs/kde/generated/sources/frameworks.json
+++ b/pkgs/kde/generated/sources/frameworks.json
@@ -1,362 +1,362 @@
 {
   "attica": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/attica-6.21.0.tar.xz",
-    "hash": "sha256-eI1ClRojey6swoUW+igfXwVLbXiCcAfys4PB0CLIS2M="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/attica-6.22.0.tar.xz",
+    "hash": "sha256-InSqKIBLqJXEIsP8JM3MiP9DWps5qIfO7ZOmCD2J/gA="
   },
   "baloo": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/baloo-6.21.0.tar.xz",
-    "hash": "sha256-XP74gwSFp9Qg+63KZ81EGCK8We/BxxsK/vIzuXVTdx4="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/baloo-6.22.0.tar.xz",
+    "hash": "sha256-V7KsGulT1Jm3NkEl/j56pYV/tTJFbs8L2iY16HWmbSo="
   },
   "bluez-qt": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/bluez-qt-6.21.0.tar.xz",
-    "hash": "sha256-6pGgTCbKYPpofs2nsJ3y30zBglTf6uTDqpE0quaZQ98="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/bluez-qt-6.22.0.tar.xz",
+    "hash": "sha256-S6mlUWfqPUa4wbR5WpQ4lz+t80MBGSr548eypJMK6H8="
   },
   "breeze-icons": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/breeze-icons-6.21.0.tar.xz",
-    "hash": "sha256-Oi1bATEpNnPhjw+3iAC0tKI+7+5IHpDroD3hfOr/XxU="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/breeze-icons-6.22.0.tar.xz",
+    "hash": "sha256-QjnEl0C55nCWA0Ik+mPRqAx+G0tTuls4Gywu9baAkw8="
   },
   "extra-cmake-modules": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/extra-cmake-modules-6.21.0.tar.xz",
-    "hash": "sha256-JnxUZ81lVaCvDUAQ8OwGlx+A8b1ckFY0JKhZO8CXanA="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/extra-cmake-modules-6.22.0.tar.xz",
+    "hash": "sha256-y4OmlXGyd8ILOmVn7wtvOb8pxDphkoK/S7B2/rTGCaY="
   },
   "frameworkintegration": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/frameworkintegration-6.21.0.tar.xz",
-    "hash": "sha256-rrgDPnyvwrcqk4V9fohx/aKoE4WmrNJ/QJ3ueauk2pc="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/frameworkintegration-6.22.0.tar.xz",
+    "hash": "sha256-Y+QU31yi58ECku7ok5Tv8ph6GeIpGxKIhRqWGChHel4="
   },
   "kapidox": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kapidox-6.21.0.tar.xz",
-    "hash": "sha256-bk249BnaNeVi3KH6dXYYU3X3vy77TvBo1+k7iA8yCF8="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kapidox-6.22.0.tar.xz",
+    "hash": "sha256-Q2+TbYxHVNzVFYW323p1RSr3wz8FRdPm8RHQ+wpEdxY="
   },
   "karchive": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/karchive-6.21.0.tar.xz",
-    "hash": "sha256-pffM2QQQUIPEQryCXBmIcr23oAmysrswsDjavWuxxsQ="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/karchive-6.22.0.tar.xz",
+    "hash": "sha256-hCVL0KUf89Xi+iK7lGMJzsUI8frnJqeuoVFJJgxNtZ0="
   },
   "kauth": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kauth-6.21.0.tar.xz",
-    "hash": "sha256-msTaU7QtDCqz42Je0ZtfTa/ZqZxDlparSdvwto+iEZo="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kauth-6.22.0.tar.xz",
+    "hash": "sha256-zxsozAEoDIbNZxLosvuWVrmwnlDszKWMXJyn9WuwcJ8="
   },
   "kbookmarks": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kbookmarks-6.21.0.tar.xz",
-    "hash": "sha256-BuLVrSIyTEpoCa6PajGSAEq9jcVru1soHBgo8y3I4Ho="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kbookmarks-6.22.0.tar.xz",
+    "hash": "sha256-qQI2ylPeRoWvKLbIZD2BssCQD6+DeEvS2jtSof1gGnk="
   },
   "kcalendarcore": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kcalendarcore-6.21.0.tar.xz",
-    "hash": "sha256-xaCqyLuLDQB6bqROnqK3/wfNcBNpqQSP+V+e6y40QX8="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kcalendarcore-6.22.0.tar.xz",
+    "hash": "sha256-yiP3RaKpuW4zZ1fdsm7ZZ+6P9OKqWhsEvd/jYKq3LGw="
   },
   "kcmutils": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kcmutils-6.21.0.tar.xz",
-    "hash": "sha256-nBgIFT2cFqqgjmi2NTzlya9nsuJLmgzXWHxGpKgejtw="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kcmutils-6.22.0.tar.xz",
+    "hash": "sha256-xu0tO+Hw5O/JGrykiv1k/wyJF/u2vDwLlyXGazueOZM="
   },
   "kcodecs": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kcodecs-6.21.0.tar.xz",
-    "hash": "sha256-2aAV6U5s+dEO4scibdECUkaJFHwwByxHK27tG3NWfhY="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kcodecs-6.22.0.tar.xz",
+    "hash": "sha256-jHqxGqW2AHs+WOZrzf36wtYtLe3hgXL1Mxqx9RAtYKM="
   },
   "kcolorscheme": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kcolorscheme-6.21.0.tar.xz",
-    "hash": "sha256-+WuyNQP/bvJiFJKkNgAAGaGXwBEk6A+JQWTG9ISY+60="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kcolorscheme-6.22.0.tar.xz",
+    "hash": "sha256-RZ9sDAty06dnW2LmFGEXNXQA7NtDkCYN+LTv+Fn4N9o="
   },
   "kcompletion": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kcompletion-6.21.0.tar.xz",
-    "hash": "sha256-kNUfNdCZdiNEj+R3M3K/3Zboaa/Ub9qAnX7Y0+iKNbo="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kcompletion-6.22.0.tar.xz",
+    "hash": "sha256-G/MkSwzgTaNMAQiZD/MA4a3k648DwScJxkekqOvn/0E="
   },
   "kconfig": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kconfig-6.21.0.tar.xz",
-    "hash": "sha256-DMHQuSImz+m4mUaAecwhOTn7+L3VuR5UVLyM38jzTiA="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kconfig-6.22.0.tar.xz",
+    "hash": "sha256-vqXPw19YbzN6pRi65PRFtol3tem+eFwViveWm/40V5A="
   },
   "kconfigwidgets": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kconfigwidgets-6.21.0.tar.xz",
-    "hash": "sha256-lja0WGHH6KBb1DK/+UyXEmcDENTjBmkxWAhDAgMltiM="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kconfigwidgets-6.22.0.tar.xz",
+    "hash": "sha256-zMoUlv1BsZND3t13+kACTCwjmPbhDEXdt+Vf/CfBDBA="
   },
   "kcontacts": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kcontacts-6.21.0.tar.xz",
-    "hash": "sha256-pr948Q12gLZjZrFEMXRrOx003DE/Hue+ibGaR2Fir2Q="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kcontacts-6.22.0.tar.xz",
+    "hash": "sha256-gurMHjfEDOVbcWcVhBlq4gp0Wem11OqyeXFdBJ+zYvY="
   },
   "kcoreaddons": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kcoreaddons-6.21.0.tar.xz",
-    "hash": "sha256-RGHct75mzFUQHCqVfAjHhx8rPqfdbwFxg4ZsRTQWPkk="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kcoreaddons-6.22.0.tar.xz",
+    "hash": "sha256-hD0nzXbKiQxPNS1vKdLiuHR4g2ArYxGRBrHrIpuV5kk="
   },
   "kcrash": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kcrash-6.21.0.tar.xz",
-    "hash": "sha256-CEVcJ7ZoRS3KK7N5VqyC5MHnBS32lJuNYizhHlyfTJQ="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kcrash-6.22.0.tar.xz",
+    "hash": "sha256-Mi18oFiMAIdG6ZezmBETKHZ7S8hzGOJKDt7aDBkecA4="
   },
   "kdav": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kdav-6.21.0.tar.xz",
-    "hash": "sha256-ta+kLuFkBLvWYmgvGmZhDvW2R56rpulRDak084Z/muI="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kdav-6.22.0.tar.xz",
+    "hash": "sha256-8F1hsTZGrD7BnHkdshFDv0h9G+JqQoHI9gY4UQFWaRQ="
   },
   "kdbusaddons": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kdbusaddons-6.21.0.tar.xz",
-    "hash": "sha256-tfTucf7vPiwj8e69iaxnlpQL2sj1RCm1z5S6+xBGInk="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kdbusaddons-6.22.0.tar.xz",
+    "hash": "sha256-eX8BhM3Rl8hsVr4pUoFNYBwvnqnuXhVaUGZtZJsoMKk="
   },
   "kdeclarative": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kdeclarative-6.21.0.tar.xz",
-    "hash": "sha256-BH2iAVNdQf/dCr/+LMuwh0rJ6Y3VCFF3JqocmaRv3rk="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kdeclarative-6.22.0.tar.xz",
+    "hash": "sha256-BVqX2hBs3B+HlsuQzdJiyPiMQVIu9ehgaMPOfcKMS+c="
   },
   "kded": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kded-6.21.0.tar.xz",
-    "hash": "sha256-NlMs/47Zi9BMnUwz5aFei78UQCK59AZcbF10VagC3aE="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kded-6.22.0.tar.xz",
+    "hash": "sha256-v+VABowkDc90Udb1c6RSuwha5TbunT+iruQGX5dy9H0="
   },
   "kdesu": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kdesu-6.21.0.tar.xz",
-    "hash": "sha256-UCnWRvFgfVQ4XQq77Yqr8ehEvt5EXEEZmKob3PC4X3Y="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kdesu-6.22.0.tar.xz",
+    "hash": "sha256-W1lHohU9n6ClAJxKKvXFXdpMEOlw3mAzVjJ/LFlihk8="
   },
   "kdnssd": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kdnssd-6.21.0.tar.xz",
-    "hash": "sha256-c9cskvMEkTPw/su8W4AkQMxi3Rb47MyLLMR83QtwVyk="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kdnssd-6.22.0.tar.xz",
+    "hash": "sha256-W+3wyJzZ1BUlgK923X2yffhWP+8hfotmx6GUfB1ilak="
   },
   "kdoctools": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kdoctools-6.21.0.tar.xz",
-    "hash": "sha256-CQc8C0L/a1u/kofN2POj+4pOdg4lLdJxh3EWFYkye5A="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kdoctools-6.22.0.tar.xz",
+    "hash": "sha256-2JPydY+eHZpSnRtXOz/EE9TD4M9LhXPs7lyZyNZqPxE="
   },
   "kfilemetadata": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kfilemetadata-6.21.0.tar.xz",
-    "hash": "sha256-2P38xUNCALJsouRuE8Qi1BW3ethiE9VhUm2oFvZT8KQ="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kfilemetadata-6.22.0.tar.xz",
+    "hash": "sha256-WOWU/bd4g9aEvWmXMe1X/yTolwwTwqG9tHD13KhPsr0="
   },
   "kglobalaccel": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kglobalaccel-6.21.0.tar.xz",
-    "hash": "sha256-Pmi4+1ci11mCyZU0R40obf41lWDKXYoQKTypDzAa7+M="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kglobalaccel-6.22.0.tar.xz",
+    "hash": "sha256-My4749CsKuyOeGQZweh1obM66EuKraMoNjnezMb/1Ng="
   },
   "kguiaddons": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kguiaddons-6.21.0.tar.xz",
-    "hash": "sha256-EknvdCvJ/M6Bs5O8RuSeIMJB54f63DFsKu0HUVKzfdA="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kguiaddons-6.22.0.tar.xz",
+    "hash": "sha256-t2Urzr6/yMH9ook8Gu/0E2xYbud//G5YnjY08OVTnu8="
   },
   "kholidays": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kholidays-6.21.0.tar.xz",
-    "hash": "sha256-keaCD/ZS6ncbIhOXRVnn/0urttnzV/QLjHIma9BDK+Q="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kholidays-6.22.0.tar.xz",
+    "hash": "sha256-ObfxxxPWxa4iW/oYpt7OIP96f0wyWgxvxKSM8+TgppA="
   },
   "ki18n": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/ki18n-6.21.0.tar.xz",
-    "hash": "sha256-1bIwRaTpiccoboZpZUQYDsdqxf0Fe1DDW9AHsnlpTY8="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/ki18n-6.22.0.tar.xz",
+    "hash": "sha256-Ipp7IrjIfO0ULKIwiU9sJdU1p4VzFMHUjhgJKaXEooo="
   },
   "kiconthemes": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kiconthemes-6.21.0.tar.xz",
-    "hash": "sha256-hzR3435v0DulZDCoT4Di4EPM7GHRPeh2JjuPIgEx3WI="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kiconthemes-6.22.0.tar.xz",
+    "hash": "sha256-gUFogFFx/32S3Bc17Go4rwVMe+VPMIup2UwaBugLPMg="
   },
   "kidletime": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kidletime-6.21.0.tar.xz",
-    "hash": "sha256-+DqUXifEE3cdIBA/ZjF4OjoNjj8lvzptGBfEt8dmwj4="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kidletime-6.22.0.tar.xz",
+    "hash": "sha256-BwG6TDIXhbpnD0qdulTFUf/UdkUcq6LHe58Hno20Ki4="
   },
   "kimageformats": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kimageformats-6.21.0.tar.xz",
-    "hash": "sha256-nHVrgeYdi17MpudWJpRUzsNhmhoTpDgDyyEEeWy/+FA="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kimageformats-6.22.0.tar.xz",
+    "hash": "sha256-1u7emnWqSzPD6K/evcyWZM9CPv/qvmhLIdwcyXKKIHM="
   },
   "kio": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kio-6.21.0.tar.xz",
-    "hash": "sha256-svc6M7gCy1K7nnw1NdMV1cYW1VTj7QfKcRyiUdsxBcY="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kio-6.22.0.tar.xz",
+    "hash": "sha256-SwPxoHD3isKjQ/E4rF+Nm8zRGSdkqqRa5Jqn9JWZJpQ="
   },
   "kirigami": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kirigami-6.21.0.tar.xz",
-    "hash": "sha256-6+DqddEh4vRQhJzpOULUbj8Go+JB0Ayjs72gHdyYC9k="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kirigami-6.22.0.tar.xz",
+    "hash": "sha256-BiJVZVkZYpxb35odMGdvuEKxM181LD+naYu4HCfnzfo="
   },
   "kitemmodels": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kitemmodels-6.21.0.tar.xz",
-    "hash": "sha256-WTkLbKTPSjBeObEQgOGu9yxTa+Vy8A9CjR2WGtJQve4="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kitemmodels-6.22.0.tar.xz",
+    "hash": "sha256-vu2Bv+DUL1894kh8sZh13RSFR6hhYBrVaAHCWMxozNQ="
   },
   "kitemviews": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kitemviews-6.21.0.tar.xz",
-    "hash": "sha256-O6qDbv+SPh3LPZid1GT7PDy5zpysamcj5+fBAI8VakY="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kitemviews-6.22.0.tar.xz",
+    "hash": "sha256-kEQgT83rYNWjJ94YkQ4kZzJvI7T6g3wwhVq/NY4w798="
   },
   "kjobwidgets": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kjobwidgets-6.21.0.tar.xz",
-    "hash": "sha256-iSs71Kgz65tyqJzM1HEza4CdeUUVv9nWuzNfG5EVefY="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kjobwidgets-6.22.0.tar.xz",
+    "hash": "sha256-zoZLzbTc/T/PCvw+Pi/LhngMkkIlIxW8AD+1R690Y/A="
   },
   "knewstuff": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/knewstuff-6.21.0.tar.xz",
-    "hash": "sha256-Z884BR15tSdb42Q4LF0UM9fBqEwPPOmtggY0Esjhr00="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/knewstuff-6.22.0.tar.xz",
+    "hash": "sha256-H21Octi2buk+7IJo+tsNFzFxb2qCyy5G8e+VXE72sbU="
   },
   "knotifications": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/knotifications-6.21.0.tar.xz",
-    "hash": "sha256-XJ4+rVAvfbxoNSVdVfsz2+StZilYd/8IqyIaQtsIBa0="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/knotifications-6.22.0.tar.xz",
+    "hash": "sha256-xJqu88zz36xzrAcVmz7g3b9uOWluRBZdOwoeoCp3QIw="
   },
   "knotifyconfig": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/knotifyconfig-6.21.0.tar.xz",
-    "hash": "sha256-H+dGFVMwTqQu27PpDciEl7UFhswsR9n2uKK00odKG0c="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/knotifyconfig-6.22.0.tar.xz",
+    "hash": "sha256-FMaGSh4Y0G93jUMvt6GGsDblk/NyGEuXIIx93d+jnbQ="
   },
   "kpackage": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kpackage-6.21.0.tar.xz",
-    "hash": "sha256-PFqWsH4orJDlHfo6/BeQIT6eGR2GfxEhMjdclaoEPHY="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kpackage-6.22.0.tar.xz",
+    "hash": "sha256-35ugstNHum4qJuSEVRypuj82UoEWc2+g6VoGoCIIAGs="
   },
   "kparts": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kparts-6.21.0.tar.xz",
-    "hash": "sha256-0A/I1zEZnEzJ+VDyWgCbOyEdA9DLNbMmc19ydDYaCRU="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kparts-6.22.0.tar.xz",
+    "hash": "sha256-4wLuRIkemP2nSHLPOs3eROtWpiXadjObWPL1UYcmIw8="
   },
   "kpeople": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kpeople-6.21.0.tar.xz",
-    "hash": "sha256-d9vRkjpS5YwNuoTGqW3kVTL3Lf6BTs5bhOaZvZwPTmE="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kpeople-6.22.0.tar.xz",
+    "hash": "sha256-R6L0jm6u0AsUY7ABEjdQ+/3MuAtQVXyF1MEeoaJg27I="
   },
   "kplotting": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kplotting-6.21.0.tar.xz",
-    "hash": "sha256-x7MZu1PLZSk6RusgntSP1MxRf/ureGVMSK1/wuyjL78="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kplotting-6.22.0.tar.xz",
+    "hash": "sha256-vy4sVjFg1T96JV4+pA3mrss04Z9eKRooSi1R/2vg8Rg="
   },
   "kpty": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kpty-6.21.0.tar.xz",
-    "hash": "sha256-Oru0uc3ok11wml3JDr3zcdiejdX6JNJDxE3+3nh367g="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kpty-6.22.0.tar.xz",
+    "hash": "sha256-6XSuNuYJ0ftIV4ITn4xqomD87o9lHaPdDRddrRwLlmM="
   },
   "kquickcharts": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kquickcharts-6.21.0.tar.xz",
-    "hash": "sha256-0AqnHa6YudvcPS8buQ05ZHs/KuXhDDqk7GEXNe46pUg="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kquickcharts-6.22.0.tar.xz",
+    "hash": "sha256-EOgsqGro4ikQoeWNufxkczXpM1vZ+tPHE8OfeUefFKQ="
   },
   "krunner": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/krunner-6.21.0.tar.xz",
-    "hash": "sha256-8Z3MVjSfEngodXKq8nPOh8d0+e7JnixDaOFkuu1RKKU="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/krunner-6.22.0.tar.xz",
+    "hash": "sha256-CUxmMJWPgqRNZosEBW9jD75Ib4MoFJojXuiAc9Q7Ego="
   },
   "kservice": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kservice-6.21.0.tar.xz",
-    "hash": "sha256-u8fCpjvkTvmmpDh3eVDivDxh84HrEBwL4/AREesENRc="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kservice-6.22.0.tar.xz",
+    "hash": "sha256-NUem9Fwaue77KgiqwkIPPQ7EUyq6Sg8d+l2dO/BU24w="
   },
   "kstatusnotifieritem": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kstatusnotifieritem-6.21.0.tar.xz",
-    "hash": "sha256-531NlDr4P9EggNvG7LnBNVofooLvvYnt+iU4TWc/1mA="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kstatusnotifieritem-6.22.0.tar.xz",
+    "hash": "sha256-U87amf7B3e+YZf+4IM6CTODIPwWtpbdQIjq8aKml8qI="
   },
   "ksvg": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/ksvg-6.21.0.tar.xz",
-    "hash": "sha256-XHUfCHeHxE4LZWxmxo2vEv1+Gg+MorehZyalFsAs/lk="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/ksvg-6.22.0.tar.xz",
+    "hash": "sha256-AfGck3vM60mxAVkO2150i1bo5KCYjYjeR0+h+mfvP/E="
   },
   "ktexteditor": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/ktexteditor-6.21.0.tar.xz",
-    "hash": "sha256-0dguzuh3+wZu59etFPLekMn2uCHYyXwOeEqYXMP5ncQ="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/ktexteditor-6.22.0.tar.xz",
+    "hash": "sha256-HZszaism7MahxbgTPqzqae14az628ewq1nBcK+pi4cU="
   },
   "ktexttemplate": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/ktexttemplate-6.21.0.tar.xz",
-    "hash": "sha256-hkZn2iGQo83UKSadkwM1fr/rPEw0y2UQcdSCxW+Ldy0="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/ktexttemplate-6.22.0.tar.xz",
+    "hash": "sha256-UwOOju25HgZyvVK9dbidGWgh2zudMKCoAvTJZOaPH30="
   },
   "ktextwidgets": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/ktextwidgets-6.21.0.tar.xz",
-    "hash": "sha256-HJPuryrIKXurruIHX4GIze4mwyscjCDDqVt7yrb/v6s="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/ktextwidgets-6.22.0.tar.xz",
+    "hash": "sha256-6WEJS8StTlHoi3/qwukUs4E+5BcduUClF/tmkX3vXPQ="
   },
   "kunitconversion": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kunitconversion-6.21.0.tar.xz",
-    "hash": "sha256-YAEaYGg1YNYxfH68nRv/09snZ1bZALKk9JYwesKbrZ0="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kunitconversion-6.22.0.tar.xz",
+    "hash": "sha256-WANXJ3+tdlnTNVXyV4OmzScoa3PN10x4G0mJ5PYke5E="
   },
   "kuserfeedback": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kuserfeedback-6.21.0.tar.xz",
-    "hash": "sha256-jE9bjFqcT2x9KE8dV/fzPa/cZmhMs16bgKvb7fA10sw="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kuserfeedback-6.22.0.tar.xz",
+    "hash": "sha256-EOLbVwNkm/03cSHqLa9ina6MwILQRXSIoEI41V2ei4c="
   },
   "kwallet": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kwallet-6.21.0.tar.xz",
-    "hash": "sha256-BA2ernTsUWTAwg5ZRp90wlsBOcnlXu8+nzv6Wi4If0g="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kwallet-6.22.0.tar.xz",
+    "hash": "sha256-EIIaRhzLm0gc7tyVm5bmAQguuSHV3/t5ern7zvclqgY="
   },
   "kwidgetsaddons": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kwidgetsaddons-6.21.0.tar.xz",
-    "hash": "sha256-FKk4Qmgxw14CGlfLKYm24Lk3m5Ntv+8+5aMzWkaJ0rw="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kwidgetsaddons-6.22.0.tar.xz",
+    "hash": "sha256-6IMqxpcFTtMkHoKZunG412ZXm35ssP2N0XbK0QrsdUs="
   },
   "kwindowsystem": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kwindowsystem-6.21.0.tar.xz",
-    "hash": "sha256-NGYLFU6FjS8umW2Y/Cy0aImpOFUbt5nnW6L7bx0GQTM="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kwindowsystem-6.22.0.tar.xz",
+    "hash": "sha256-KCHakoVOd9TSrMtbbybRiaPmIkb8Dcr70E8aeAkOUZU="
   },
   "kxmlgui": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/kxmlgui-6.21.0.tar.xz",
-    "hash": "sha256-zr85C2W9U1XWQbW+27yAcSnTmEqLwhsI1yaBXG2blww="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/kxmlgui-6.22.0.tar.xz",
+    "hash": "sha256-BjURuKLEmM3QOhg2bskYLz8SGk2TZoiIyaor7UmXOsM="
   },
   "modemmanager-qt": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/modemmanager-qt-6.21.0.tar.xz",
-    "hash": "sha256-WMyuvnqPlHDCN5gN/zafDyzLV4L813uqolJ5yED8i2A="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/modemmanager-qt-6.22.0.tar.xz",
+    "hash": "sha256-BCY2iP25+S6xPDoH0aCi9i0FebI/3TgFgvT9KONzh3I="
   },
   "networkmanager-qt": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/networkmanager-qt-6.21.0.tar.xz",
-    "hash": "sha256-U1MLKNIfGek/Bjg/P/svQ/lMG/dRp+pDdjGkHtel8UA="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/networkmanager-qt-6.22.0.tar.xz",
+    "hash": "sha256-cHrC1dyWSW3MmWbvIQDDNuB6m2zzrQfYPgPG12w4Dm4="
   },
   "prison": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/prison-6.21.0.tar.xz",
-    "hash": "sha256-BIulls2OCNNvqhF57DevSD6p7BAXEBhtdSmBF7wJiis="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/prison-6.22.0.tar.xz",
+    "hash": "sha256-xA1pJge9rfjb1aVnYSibHulpc/BIyjZx52BRnirkM5o="
   },
   "purpose": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/purpose-6.21.0.tar.xz",
-    "hash": "sha256-AyaHerizJJFIK4CSXRuG+4p6fzpYfdElFi5/tVqNXoc="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/purpose-6.22.0.tar.xz",
+    "hash": "sha256-opElg5SPQj5NZm+cvxzxrEY6JG4Q5xcHi0gx9gzCGYw="
   },
   "qqc2-desktop-style": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/qqc2-desktop-style-6.21.0.tar.xz",
-    "hash": "sha256-4gF7Ny614bEpfkhTOwta1gKoW1aH5ZMS9+zpHNFLdjg="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/qqc2-desktop-style-6.22.0.tar.xz",
+    "hash": "sha256-sHhggIc3KNTCTs7Y9NYvZyY3GPtdxpnUdpY2Iyi4H64="
   },
   "solid": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/solid-6.21.0.tar.xz",
-    "hash": "sha256-P/0H6LYjNkyDw2sjeyg4PJFlEnJRKfzw+j/0a3KJBig="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/solid-6.22.0.tar.xz",
+    "hash": "sha256-QRUxVC4qvDalxEZgXqpkxioA73uFFIxHe6mZthCbW/M="
   },
   "sonnet": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/sonnet-6.21.0.tar.xz",
-    "hash": "sha256-AEZtUQCuHS6vDP5J9XYFWiwl2mQxEYqO+NrwmmFeVn8="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/sonnet-6.22.0.tar.xz",
+    "hash": "sha256-yP3Ed2ZuE+4Q/7P8k4MazwMLBKa2chcqJ2a/noH+gNg="
   },
   "syndication": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/syndication-6.21.0.tar.xz",
-    "hash": "sha256-fqP21GcQpu4Sw3ZLP1s6IkCyLKAfEGcAJitGslsOCrs="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/syndication-6.22.0.tar.xz",
+    "hash": "sha256-+vOojmcRsGo17fKMQV/WZbVpmnyv7m/tLLSZfzGNjeA="
   },
   "syntax-highlighting": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/syntax-highlighting-6.21.0.tar.xz",
-    "hash": "sha256-61LmkLynms1OhGEOEQ/y9jhNUWZ9bYzRZtjpKZ5dtFk="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/syntax-highlighting-6.22.0.tar.xz",
+    "hash": "sha256-ULc+qZQT3ZiPo0/RaRKbzb/h3DtDxI1fkrutslEacoo="
   },
   "threadweaver": {
-    "version": "6.21.0",
-    "url": "mirror://kde/stable/frameworks/6.21/threadweaver-6.21.0.tar.xz",
-    "hash": "sha256-PW+UciyjKfFpfoDYNF2W5RMEcHc5m767Djos3Bd/BOU="
+    "version": "6.22.0",
+    "url": "mirror://kde/stable/frameworks/6.22/threadweaver-6.22.0.tar.xz",
+    "hash": "sha256-L1HjEnedxfWS6N702yJcPEBTHYceik0xqPKiLeKmWCs="
   }
 }
\ No newline at end of file
