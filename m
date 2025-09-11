From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages: Gear 25.08.0 -> 25.08.1
Date: Thu, 11 Sep 2025 06:50:11 +0000
Message-ID: <441981.patch.2e87d6f2eeac@nixpkgs.nixlore.dev>
In-Reply-To: <441981@nixpkgs.nixlore.dev>
References: <441981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441981/commits/2e87d6f2eeac9b54d65baa9fb410e37f79104513
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/akonadi/default.nix    |    8 -
 pkgs/kde/generated/sources/gear.json | 1494 +++++++++++++-------------
 2 files changed, 747 insertions(+), 755 deletions(-)

diff --git a/pkgs/kde/gear/akonadi/default.nix b/pkgs/kde/gear/akonadi/default.nix
index 8e4023cc5ff6..1b84ee1212f0 100644
--- a/pkgs/kde/gear/akonadi/default.nix
+++ b/pkgs/kde/gear/akonadi/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   mkKdeDerivation,
-  fetchpatch,
   qttools,
   accounts-qt,
   kaccounts-integration,
@@ -25,13 +24,6 @@ mkKdeDerivation {
   patches = [
     # Always regenerate MySQL config, as the store paths don't have accurate timestamps
     ./ignore-mysql-config-timestamp.patch
-
-    # Backport fix for Merkuro account settings not opening
-    # FIXME: remove in next update
-    (fetchpatch {
-      url = "https://invent.kde.org/pim/akonadi/-/commit/8a2dfd13b3c4730636a962121368d49c57f79273.patch";
-      hash = "sha256-r3jQUxbKvZbpKWg6SUQTyFpos7aLC5cNoByl22vpaR8=";
-    })
   ];
 
   extraCmakeFlags = [
diff --git a/pkgs/kde/generated/sources/gear.json b/pkgs/kde/generated/sources/gear.json
index ff561cc90a32..af63ba7d9c4f 100644
--- a/pkgs/kde/generated/sources/gear.json
+++ b/pkgs/kde/generated/sources/gear.json
@@ -1,1247 +1,1247 @@
 {
   "accessibility-inspector": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/accessibility-inspector-25.08.0.tar.xz",
-    "hash": "sha256-J7aZRkoesjQIEAv+Xryj3qBUR4kDCQCba6E+4Pim8ak="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/accessibility-inspector-25.08.1.tar.xz",
+    "hash": "sha256-uxrdoVonmK3BpIaCprcj3V9pEcnhZat/qZUr7oTqPnE="
   },
   "akonadi": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/akonadi-25.08.0.tar.xz",
-    "hash": "sha256-17editAh87vhQQu9LBdV0/pUpyfHDrkAjcz5TmQqZk4="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/akonadi-25.08.1.tar.xz",
+    "hash": "sha256-0yrVQ1u3ydoGoAz+8IBPjXd4T/z4UhuVEAXBA1Vyr94="
   },
   "akonadi-calendar": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/akonadi-calendar-25.08.0.tar.xz",
-    "hash": "sha256-VR1woFKKHWUah7YewoiCWxNA1Sf51yHdlfjKiwP0lds="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/akonadi-calendar-25.08.1.tar.xz",
+    "hash": "sha256-N75Kb02zcqXBrHwthyF7aM0yItYiiYOJcox85pi0iFw="
   },
   "akonadi-calendar-tools": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/akonadi-calendar-tools-25.08.0.tar.xz",
-    "hash": "sha256-J+bVrKcou9wVY4Ly54O17S+MRD3F47/DvS2JORwWbeg="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/akonadi-calendar-tools-25.08.1.tar.xz",
+    "hash": "sha256-WKQLSMjDaqX0pfW9//VvLtGU/Mk1TaXgkStgC60qkgw="
   },
   "akonadi-contacts": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/akonadi-contacts-25.08.0.tar.xz",
-    "hash": "sha256-TFkMct5WfgtrZ1X54Ft41fL/Dr3oJlQKzjhPnSU9i9M="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/akonadi-contacts-25.08.1.tar.xz",
+    "hash": "sha256-iTpfU/j96/3uXBmy/D/EVEFlTKmObF5hBXrersq7Pxs="
   },
   "akonadi-import-wizard": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/akonadi-import-wizard-25.08.0.tar.xz",
-    "hash": "sha256-VzXGsZgZ1XONcKDVH+7jXaH+yF+DucnP9UeRKGNlW68="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/akonadi-import-wizard-25.08.1.tar.xz",
+    "hash": "sha256-PwMJ7Dtkk4fGzxlHXpirBrUsyqLKnA2V/lpr/OkwJxI="
   },
   "akonadi-mime": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/akonadi-mime-25.08.0.tar.xz",
-    "hash": "sha256-9oBsraxuajJpucMeXueqa4Yxrwue3UjyPWspCeXLJfE="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/akonadi-mime-25.08.1.tar.xz",
+    "hash": "sha256-VtCpS7pq9d250hlXKtPWvwoDU6e4ju6P4rj9q5EpN2w="
   },
   "akonadi-search": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/akonadi-search-25.08.0.tar.xz",
-    "hash": "sha256-9j7hY2+RvO9tPINsK1zIfsDBg/XWmzc26A4saQuddcI="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/akonadi-search-25.08.1.tar.xz",
+    "hash": "sha256-x/XWueALhyAKrvhwQq/TOV1Fj4CFfMXrHB/vQbT7vLk="
   },
   "akonadiconsole": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/akonadiconsole-25.08.0.tar.xz",
-    "hash": "sha256-/ZID4ppDjraG0zsO+JtWa9CjsuA2cFfJNqryAjeufRA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/akonadiconsole-25.08.1.tar.xz",
+    "hash": "sha256-ZkkkDORrJaTeVQUlSLuEUp1/8r+o3lc47fBorC2RKtM="
   },
   "akregator": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/akregator-25.08.0.tar.xz",
-    "hash": "sha256-zKlqmZcd7AhuKmEP5WFxVRA4mzMWrmJLPEqjEmH6eN4="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/akregator-25.08.1.tar.xz",
+    "hash": "sha256-uzqVcIj3mUNZVEsID33bTu0YhEx6A/az/ZKPXIO/fO0="
   },
   "alligator": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/alligator-25.08.0.tar.xz",
-    "hash": "sha256-uznCRPfibQbTQlFajmmIj756XqO3wiT/HwoMJxijLYw="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/alligator-25.08.1.tar.xz",
+    "hash": "sha256-cBPCBhwDGzYNccwKaSZ53jPciAQCecQoypdjmUDYqmc="
   },
   "analitza": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/analitza-25.08.0.tar.xz",
-    "hash": "sha256-jUd/CvFLuffBUDOp14mHpwZxNa/8R/Ge3dqC52w200s="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/analitza-25.08.1.tar.xz",
+    "hash": "sha256-YDvzsSZpLeAXqVp4G4au+RUS2dtRTs3UpeevdbfgDRQ="
   },
   "angelfish": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/angelfish-25.08.0.tar.xz",
-    "hash": "sha256-CSYyWhnyzHLkpU/azsXrfLFQROYSnSjRqVmnBq0cLXw="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/angelfish-25.08.1.tar.xz",
+    "hash": "sha256-vJGUMNluBC8acYHgdME1dtBAZeXACgs4iIEkSRydF3Q="
   },
   "arianna": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/arianna-25.08.0.tar.xz",
-    "hash": "sha256-0ytQkLvnKTxqHFHASr25aUgPW2v+vkHoaJzNHI5rug4="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/arianna-25.08.1.tar.xz",
+    "hash": "sha256-GBzu6OPR5QUIYt/cn+kVUu43yinuv9YAs0sBWqRCQYM="
   },
   "ark": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/ark-25.08.0.tar.xz",
-    "hash": "sha256-OR+uegh1fdXMKwCBJRxROFk0XknTDOfxDD2l9M5Lo6A="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/ark-25.08.1.tar.xz",
+    "hash": "sha256-L+u6sRiB49MvRMQQcEHVOx1TU8jJXE1lNqtX3glY+W8="
   },
   "artikulate": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/artikulate-25.08.0.tar.xz",
-    "hash": "sha256-knA9p1bTgOL4y3PJGSdp/BjZKuo/jbjhxul7m0yLvak="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/artikulate-25.08.1.tar.xz",
+    "hash": "sha256-uVv16OSMus3KcruCXKdL5Z0LTN2UEyk7dFU0hdnLboI="
   },
   "audex": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/audex-25.08.0.tar.xz",
-    "hash": "sha256-J6xghQEyBtxGNkwFjXXTUeoJ7vjgv95WJF8odFfYXDI="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/audex-25.08.1.tar.xz",
+    "hash": "sha256-n3PthFbtTto4e5cxxwRfInzVFlPDDq+lmkRkQwCUiSM="
   },
   "audiocd-kio": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/audiocd-kio-25.08.0.tar.xz",
-    "hash": "sha256-faXOXUvpy2bmDkcdYVo9YGd2q8SHEsW2ItEd3xaVU/s="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/audiocd-kio-25.08.1.tar.xz",
+    "hash": "sha256-ZyvB3/9NIocF1Jml/YGNi9tZRudPYjqc4fItRgrswHA="
   },
   "audiotube": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/audiotube-25.08.0.tar.xz",
-    "hash": "sha256-kCibQDNSoeWBzjD3aJtWVXul4yIF7t19/BrGk5ImZqI="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/audiotube-25.08.1.tar.xz",
+    "hash": "sha256-5I2xVJkJIu1w3HOyxNfKUZd2iWwTzjy2/RF9sy/l4tw="
   },
   "baloo-widgets": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/baloo-widgets-25.08.0.tar.xz",
-    "hash": "sha256-x346dh2zz8E8lqFDa/bXM5ZRQrrTDokAHJeRGbuOuyQ="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/baloo-widgets-25.08.1.tar.xz",
+    "hash": "sha256-hk12VG2tIc77aPdhUE3Im7/isk/EA+01ifpgm6h2VfE="
   },
   "blinken": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/blinken-25.08.0.tar.xz",
-    "hash": "sha256-ZZvGnoEcckfoAcBpYGa/uMyfcOIj9AGliwi7a9g9NaQ="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/blinken-25.08.1.tar.xz",
+    "hash": "sha256-35JouKPBnlccSaFtKg35r4NEZ4YUYdM4lPCnd1M+bEs="
   },
   "bomber": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/bomber-25.08.0.tar.xz",
-    "hash": "sha256-LyArNs4we6yVzTQgS69GXFmJeHoIG9sQ8ClFLcCPtR0="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/bomber-25.08.1.tar.xz",
+    "hash": "sha256-wDwQMFD3Wums3U5WuVgP01xxtxTJptkBJNfrOTjFy+w="
   },
   "bovo": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/bovo-25.08.0.tar.xz",
-    "hash": "sha256-PRwUPK5uziiN6K5CiZqWLJo9TEVAVvdLySKDUdd6zCY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/bovo-25.08.1.tar.xz",
+    "hash": "sha256-vxHs/291SkggQs5fIHHCN/OikvYv0gDO689hQfQ+Zt0="
   },
   "calendarsupport": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/calendarsupport-25.08.0.tar.xz",
-    "hash": "sha256-OGynFmP0HhMTnlOEfLr0fSKA/o0pkH6NmYnf7Cuqs5c="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/calendarsupport-25.08.1.tar.xz",
+    "hash": "sha256-IvggbvqT4CAQEki239ZKCCurPzpcSMm1CjAUc/kf5Ec="
   },
   "calindori": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/calindori-25.08.0.tar.xz",
-    "hash": "sha256-RQDAPYHiRG76KwWhG7ghv5ZwdkreG+hz3xDrLizwJaY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/calindori-25.08.1.tar.xz",
+    "hash": "sha256-rsMe8O5BCaBFru8aI0qNmbQ/PB1/cJQCn/L2CaPat94="
   },
   "calligra": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/calligra-25.08.0.tar.xz",
-    "hash": "sha256-M2b1KM4c+s2PBbJKofKZsnu9bxMyLO/j2KXJCeFvEaA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/calligra-25.08.1.tar.xz",
+    "hash": "sha256-M2RIGI/C/4ie/CEEkYO0aJ5VB9WH0+i9LCWCwvnP6N8="
   },
   "cantor": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/cantor-25.08.0.tar.xz",
-    "hash": "sha256-XJj6NrrDUApX0HgToQG+cJxYqgq3VdTJyforP4g2I40="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/cantor-25.08.1.tar.xz",
+    "hash": "sha256-HpKqbKYb4GU4jRDw28mgk5OJMZCguufJjN/YY89K25Q="
   },
   "colord-kde": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/colord-kde-25.08.0.tar.xz",
-    "hash": "sha256-c6YZ3lMcdghpc+/ODuGhUgvThc/y5XCOKSESM1TEVSo="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/colord-kde-25.08.1.tar.xz",
+    "hash": "sha256-pC53qPrwzFhStLaf4nwWqeaqEK1e1DaYK99+FECeuKM="
   },
   "dolphin": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/dolphin-25.08.0.tar.xz",
-    "hash": "sha256-3dXlYiWUeSSQaVmZGIxiFcOggheHxx37V9v90I4c6TU="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/dolphin-25.08.1.tar.xz",
+    "hash": "sha256-CLBRwGlnJP2NYg/6avwb/wgFkqNWt5ziu1C8hBBx6s0="
   },
   "dolphin-plugins": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/dolphin-plugins-25.08.0.tar.xz",
-    "hash": "sha256-TnVSUl3Dow1uUhuc5dfjTesLrDR0xiGJSxFWenQ+zM8="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/dolphin-plugins-25.08.1.tar.xz",
+    "hash": "sha256-d/Qi1f2F31QHB8/arwQgg4QaK4+ni6dP/68n9tMcGcs="
   },
   "dragon": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/dragon-25.08.0.tar.xz",
-    "hash": "sha256-tywG8c5GXdPXvkfWnsOjWI3dRkzA9dNRqNftR8hYRqk="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/dragon-25.08.1.tar.xz",
+    "hash": "sha256-v28+GY0el2jOq8d9zMEw8qa0MmDsI/KWT5Sr3F1fdx8="
   },
   "elisa": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/elisa-25.08.0.tar.xz",
-    "hash": "sha256-dgKcVOknhzA5w8KCraeHp48dDW28j6m9LoGa7sXfLVw="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/elisa-25.08.1.tar.xz",
+    "hash": "sha256-a7oe3Qy4c0PpU5DPKWd+9Y14hkio9hArZD8UHF1/JOg="
   },
   "eventviews": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/eventviews-25.08.0.tar.xz",
-    "hash": "sha256-ZoHdlnsni7SpMNafJqBC75egPc+Y3Ow3IvaIffWRb8E="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/eventviews-25.08.1.tar.xz",
+    "hash": "sha256-XGvGqHRlUQWUfXdgBU5ZtX2k53eS0/1SDO0ct1lrnQE="
   },
   "falkon": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/falkon-25.08.0.tar.xz",
-    "hash": "sha256-XNgCOuS2Z/p3WxCalMTizqqfW/UxrZZWZzCI0caahmc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/falkon-25.08.1.tar.xz",
+    "hash": "sha256-/Tg68H/1KjCxudqJoB2auenxr6X8JWdSa6IxQyrniYA="
   },
   "ffmpegthumbs": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/ffmpegthumbs-25.08.0.tar.xz",
-    "hash": "sha256-6TUPRZmwYBFcKUFrXHHiNiPk3O1USw+k/mV7YSGVYhs="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/ffmpegthumbs-25.08.1.tar.xz",
+    "hash": "sha256-LDAjg2OUWFF5yH9RZm4k5/W4OrtJLad8XPvDLN+T298="
   },
   "filelight": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/filelight-25.08.0.tar.xz",
-    "hash": "sha256-YIBkntdiEXinrv8dMHBinKo9kdpJeLzFtWjHW+31MYU="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/filelight-25.08.1.tar.xz",
+    "hash": "sha256-F/jPS0eMU9rpIeLFVJ4/fN3T2r7duPdcVR4tvvKa26U="
   },
   "francis": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/francis-25.08.0.tar.xz",
-    "hash": "sha256-iyhQlVQITeNwNJYdHsJECFVsu4Yw5Vt0ryg5UhaH3Rs="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/francis-25.08.1.tar.xz",
+    "hash": "sha256-2ZIt3S8LCspLM0kEUMLg1aARjyNSarx9E4z9j6i3s7M="
   },
   "ghostwriter": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/ghostwriter-25.08.0.tar.xz",
-    "hash": "sha256-4mOEDm5KXyTKRsYVz6/QxLeSNJu2Y1SkCsO+7wC12Lc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/ghostwriter-25.08.1.tar.xz",
+    "hash": "sha256-srJ+9dAuF0mF1Updpqbdhuy/LN90/03moMDmedMAjEI="
   },
   "granatier": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/granatier-25.08.0.tar.xz",
-    "hash": "sha256-tNY7JOeTK10CSSlqusxldIZeXgWGbY7otj3BHU/GwKM="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/granatier-25.08.1.tar.xz",
+    "hash": "sha256-xjtC75o+nswkJ9Cvbl60MnlDruspnzA5Z7Wx3QkGZ4Y="
   },
   "grantlee-editor": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/grantlee-editor-25.08.0.tar.xz",
-    "hash": "sha256-sZUcK3hqLekJAn83xkRHTL2LTAyTUYqiV5nALY8Vuwc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/grantlee-editor-25.08.1.tar.xz",
+    "hash": "sha256-EHsWjm8pb237vfO93H8yAB44uge1GDGheMVp+Mg4hzg="
   },
   "grantleetheme": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/grantleetheme-25.08.0.tar.xz",
-    "hash": "sha256-4rRXp9QIvj3Fan2w3JcJN9RQmswyNJKNw1UUKmurT9k="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/grantleetheme-25.08.1.tar.xz",
+    "hash": "sha256-8Z2a4sS6I6Mwo9zqxyq38YVmU0tAh55UPF7GxyrX5/E="
   },
   "gwenview": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/gwenview-25.08.0.tar.xz",
-    "hash": "sha256-W/G/zO3vZZ9N+ROt3dZKLJZNObhM8UJxBLsV26qG8I4="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/gwenview-25.08.1.tar.xz",
+    "hash": "sha256-TZLu+P1UOTDP9oEAYrwdn/EDOUJHUWv+8e3NG9Z61nw="
   },
   "incidenceeditor": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/incidenceeditor-25.08.0.tar.xz",
-    "hash": "sha256-sr1G+oE42inWGBD04oP/mkNslufoes9SSRESSG0yiyU="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/incidenceeditor-25.08.1.tar.xz",
+    "hash": "sha256-4VZ1OZl1tzYXr1G3rVygfxBZCNKr7ahifn7BvcPkC9U="
   },
   "isoimagewriter": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/isoimagewriter-25.08.0.tar.xz",
-    "hash": "sha256-HNr+fUBLK6egCQH26GCiOnFyrJl3dMin0LaW7fzF5OA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/isoimagewriter-25.08.1.tar.xz",
+    "hash": "sha256-YIgTK++mS9F4nZzwef+gMaZsrUlMOXHv3Bz0w2hHEIs="
   },
   "itinerary": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/itinerary-25.08.0.tar.xz",
-    "hash": "sha256-HywQwfR6WRn0R6zN9gmXA4pSima47hcvzBhN0r0vJxY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/itinerary-25.08.1.tar.xz",
+    "hash": "sha256-O5XQGenqDGElP3aPXIAiQtveBiyH5CsvF4c1sELnOFM="
   },
   "juk": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/juk-25.08.0.tar.xz",
-    "hash": "sha256-Gz7bXg5KX1CbJGDy031VM1OZP+946F7An4eHchX6EfA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/juk-25.08.1.tar.xz",
+    "hash": "sha256-OaJLXKtcc56fDu0xlU1Ih+llMffa0IQZPT/yzbDXjdc="
   },
   "k3b": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/k3b-25.08.0.tar.xz",
-    "hash": "sha256-6+lnVDqSVu8Hz97wN2axC6OctD/AvAXNU/wNjYuz+3s="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/k3b-25.08.1.tar.xz",
+    "hash": "sha256-h8zgViJfChrTPCZIyToNGvNRDen22tBjV8HZf9dyFTY="
   },
   "kaccounts-integration": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kaccounts-integration-25.08.0.tar.xz",
-    "hash": "sha256-cUeUfkojZ2DO0uZfnkt9r/2tPk6GWhQvSRpp+6rVpuo="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kaccounts-integration-25.08.1.tar.xz",
+    "hash": "sha256-bsYs2zKpdjy1j+4Lw0ERaL9jTG2R16v3sesOfdS9qDk="
   },
   "kaccounts-providers": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kaccounts-providers-25.08.0.tar.xz",
-    "hash": "sha256-PxQ05zgWNfLQ4xt9gQmfzTJq67kPyeAeUTyGXAXtHEc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kaccounts-providers-25.08.1.tar.xz",
+    "hash": "sha256-kctPptEifxvBpRiLnAiTxjJ7Y0wq7v3zpRYpK59tYxg="
   },
   "kaddressbook": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kaddressbook-25.08.0.tar.xz",
-    "hash": "sha256-vQX/vsZ5twGyvcXaK5fIO9gUN6M5h3H8SwPvu3rBpkc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kaddressbook-25.08.1.tar.xz",
+    "hash": "sha256-3fZKenBOGQtJ6UzFmCpAKI4zjYYw26h2sHgvKSvHIMI="
   },
   "kajongg": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kajongg-25.08.0.tar.xz",
-    "hash": "sha256-HLb5Va8LXoraspZ3dYg40CiytwKnz/Q9vUsidae8bO8="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kajongg-25.08.1.tar.xz",
+    "hash": "sha256-JzAgmX7l1PqX0Ftw/N8xpopKO+F4/BGug4/cBE559uk="
   },
   "kalarm": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kalarm-25.08.0.tar.xz",
-    "hash": "sha256-ZlUErl5rjOcKDdwPoclygn7da16GgGbUmQoUZtqo/g0="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kalarm-25.08.1.tar.xz",
+    "hash": "sha256-o/OdrE0Ny8Yp32WWZV5vri1JETua//Pc0jvCJtfqJXY="
   },
   "kalgebra": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kalgebra-25.08.0.tar.xz",
-    "hash": "sha256-ViYYWk7aUm/c+JTcmf9DeW1ZsPThzHpSh0lIltsNrSA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kalgebra-25.08.1.tar.xz",
+    "hash": "sha256-0AeksrBKNroQqchNce5HI0mifnRyqLg1zqGtYBcu3Vg="
   },
   "kalk": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kalk-25.08.0.tar.xz",
-    "hash": "sha256-IOyy1nYNCMM/tf0EHwIC9yCchxTBztEP9RiCBupBS04="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kalk-25.08.1.tar.xz",
+    "hash": "sha256-Ys+ziljNezPf1e/h6ePEhsFhXh75Knh9TGPge413r5w="
   },
   "kalm": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kalm-25.08.0.tar.xz",
-    "hash": "sha256-wRBTYyygcgtS02cwHkgWL4cZ2GZnrSCfyCbEE4rO370="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kalm-25.08.1.tar.xz",
+    "hash": "sha256-auycy9yOrMqO2ETcoKAHei6PrpfGnLPeBAV0Sipfi9Y="
   },
   "kalzium": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kalzium-25.08.0.tar.xz",
-    "hash": "sha256-h2Vzfnuut/sNDBYRLOEWlN25ChAujms+cj2unVlbhSk="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kalzium-25.08.1.tar.xz",
+    "hash": "sha256-ZOy6fwzIMz7lKPyVHlAOWR0mM4DnKvWeNrN2VKjhros="
   },
   "kamera": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kamera-25.08.0.tar.xz",
-    "hash": "sha256-JJrwbxNs5taRRpVFGPtMxwITXGc8TzRIXMkiQ/69GsU="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kamera-25.08.1.tar.xz",
+    "hash": "sha256-FgbeJCp1uyYG06K1sekhEnXh8SKHr7vQGOn8DItPckg="
   },
   "kamoso": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kamoso-25.08.0.tar.xz",
-    "hash": "sha256-MtwUhk+ktjTOBXvylkfK17/awVooK6LKmPQjCygUIWA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kamoso-25.08.1.tar.xz",
+    "hash": "sha256-xTR7sRF4mpsYjIXoH6wz52Crfv5/FN2wtompZXWuWzs="
   },
   "kanagram": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kanagram-25.08.0.tar.xz",
-    "hash": "sha256-qAhuP4qKj69Ah41DmqdUZBRE2TyLDQxSkEdTCr30ZAY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kanagram-25.08.1.tar.xz",
+    "hash": "sha256-Q5d4whQ2bqBX/MpjedBwAWoxIMeoH2hQg/r669D8rgc="
   },
   "kapman": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kapman-25.08.0.tar.xz",
-    "hash": "sha256-RG1XLd6Zgwd4+2frjReKVOSJZkRrMM2krMyCNkKNspA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kapman-25.08.1.tar.xz",
+    "hash": "sha256-gj0TaJ2ew/9fmS/2JdH8brSBIxSDAYGhcD7UWRGEdV8="
   },
   "kapptemplate": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kapptemplate-25.08.0.tar.xz",
-    "hash": "sha256-9CMBZBTEhsCo97uHJjPrM5gLPfqSdliIfbaOr6u0ACs="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kapptemplate-25.08.1.tar.xz",
+    "hash": "sha256-HyVINS//hrMV6q1d86rpT4U+yL+RBVOyxIilDTI5e0I="
   },
   "kasts": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kasts-25.08.0.tar.xz",
-    "hash": "sha256-x8tdPOSA2XuWQC2Pnc/EDARlpOHP41E/t8zveOXrJ1w="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kasts-25.08.1.tar.xz",
+    "hash": "sha256-0hx/hFlZkv928pd4nHOUTHgV50bi02eS0krQ6udYMDo="
   },
   "kate": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kate-25.08.0.tar.xz",
-    "hash": "sha256-f+13m3bahvaHyVCcHCK0GbKpfVfEHmk9iAZktsIKLzc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kate-25.08.1.tar.xz",
+    "hash": "sha256-a1+dJA2lp2aOJkPkFTq2O/eELsBgXV1Ys/WqPl8r6OE="
   },
   "katomic": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/katomic-25.08.0.tar.xz",
-    "hash": "sha256-1IlNY5foI1Ufh++tUKGWJElsYOPT4pvs76onrBSMCag="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/katomic-25.08.1.tar.xz",
+    "hash": "sha256-QlIxy1y5BHp9fsOFtxWIRJFKN+DACCK8um41eE8Xkoo="
   },
   "kbackup": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kbackup-25.08.0.tar.xz",
-    "hash": "sha256-f/pWS2LIYN2BJyMaxQqKumWadRXh1CcNU8qugXxX5O4="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kbackup-25.08.1.tar.xz",
+    "hash": "sha256-oHd0GDiJhGNab0tENCoJpTL38yZUXqwSD/MtywTaL0s="
   },
   "kblackbox": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kblackbox-25.08.0.tar.xz",
-    "hash": "sha256-S9dphJPm1bXw/iq1E16RKMqw6TvRMTL5CCbUa8yGE5w="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kblackbox-25.08.1.tar.xz",
+    "hash": "sha256-WGZHkZ78AkAv7Jq3dGoKZDPtvcRov/iYeNRMRgfmlyg="
   },
   "kblocks": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kblocks-25.08.0.tar.xz",
-    "hash": "sha256-G9OGW2xhL8MSppMMdidFQb9OCSv0QCNRPSFKFZ/ObJY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kblocks-25.08.1.tar.xz",
+    "hash": "sha256-keTQmj96+dkemXSkFnkCAO/FGfjaE0cHXh1KXM6NTP8="
   },
   "kbounce": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kbounce-25.08.0.tar.xz",
-    "hash": "sha256-BaPHjlnBzwXPWXIcl/TDdFv+wcI/qbWkdREyZNYIoXY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kbounce-25.08.1.tar.xz",
+    "hash": "sha256-yHzkuuXkdCYg6EgMRGbaMaGNOP3Jhl603BPCjwPUmfo="
   },
   "kbreakout": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kbreakout-25.08.0.tar.xz",
-    "hash": "sha256-I/DPXRgUv7jzlqTQKXPBORoO1P5/Rb2RvL31cY27bKc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kbreakout-25.08.1.tar.xz",
+    "hash": "sha256-+T8ODk+417w6UQjBk76veDZr5FBCLJTl3UJ/X4+a0tU="
   },
   "kbruch": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kbruch-25.08.0.tar.xz",
-    "hash": "sha256-KLpV5Rzkm1bOMAYWZ66J9pZc+NkYaphYWGR6sxqQTj0="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kbruch-25.08.1.tar.xz",
+    "hash": "sha256-stupm3A5ypinfVbQiLqg8xVm3ttf+sybiMj9F6LQV3Y="
   },
   "kcachegrind": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kcachegrind-25.08.0.tar.xz",
-    "hash": "sha256-QlPYZDpeHJJhvkcKxhyPXrLOchA2EVriBKw6q2s4oKQ="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kcachegrind-25.08.1.tar.xz",
+    "hash": "sha256-ZeuG7iDP5fnGhVTiB1j6kHz8mFGAixRBUZJhJWD2cIU="
   },
   "kcalc": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kcalc-25.08.0.tar.xz",
-    "hash": "sha256-RJoNiCfERzXzTN3b3KnD4Diz3rzIbGCle8o+1CUS1fk="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kcalc-25.08.1.tar.xz",
+    "hash": "sha256-+pqJKsU53CUOS9skM1jYWaoCS/ZUeVdsWgica0Q1wVU="
   },
   "kcalutils": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kcalutils-25.08.0.tar.xz",
-    "hash": "sha256-bbL2bQ7VgXFSMwqh5hq6NQ29vLDvk1WXzrr8P2msFco="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kcalutils-25.08.1.tar.xz",
+    "hash": "sha256-dPsBW++9CNRJ8f8sOSGCZ6bN5+3j4oFCq7py1erRKwg="
   },
   "kcharselect": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kcharselect-25.08.0.tar.xz",
-    "hash": "sha256-7J8r4OEZsce/8zY9TUBaP6WMnN3qto483+HQp5CNPuU="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kcharselect-25.08.1.tar.xz",
+    "hash": "sha256-X7N1bW04iUfaLSsftp22YJgj8MQ7RkuIw+yfTw0T1hg="
   },
   "kclock": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kclock-25.08.0.tar.xz",
-    "hash": "sha256-sP6MOkxCPFykDZ2u8ofx2ESY6msqz2avVb29d+B3+JY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kclock-25.08.1.tar.xz",
+    "hash": "sha256-uqNSyboXX+WkO+PwPxo5AJdT92iYuy1y8+Yl/VHggMQ="
   },
   "kcolorchooser": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kcolorchooser-25.08.0.tar.xz",
-    "hash": "sha256-pWgxauvqiOKvQSWlcPQMTE0gi82lyfMlYUbt86J/Ub0="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kcolorchooser-25.08.1.tar.xz",
+    "hash": "sha256-kHMCwDfuKRdw5W/5wOOzpUE6QNmk0DUtyPiCaF1zKSE="
   },
   "kcron": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kcron-25.08.0.tar.xz",
-    "hash": "sha256-9w6tbuJRdZOVwfZBU3DVxw+FclIN8RnbhcpJS3Ubq/s="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kcron-25.08.1.tar.xz",
+    "hash": "sha256-tBF+ZCPCC+UVBWdXCh3DsDYSFYdXznRAh261MKWijFY="
   },
   "kde-dev-scripts": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kde-dev-scripts-25.08.0.tar.xz",
-    "hash": "sha256-0JUvJECz0fWUdUxqUUxLKaIDvhGHgXr00Q0c//kvQc0="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kde-dev-scripts-25.08.1.tar.xz",
+    "hash": "sha256-RzKsU/kea3DkhJFvv70uZwkmCzhf3NL7Sdy3hUOD9vc="
   },
   "kde-dev-utils": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kde-dev-utils-25.08.0.tar.xz",
-    "hash": "sha256-bL1e55+3rZCayB3fLCkW/oYEeqvoyitgYDT3Z0SjE5M="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kde-dev-utils-25.08.1.tar.xz",
+    "hash": "sha256-KOrlbXEV74Xhk8aXEtyhim/vn3tzOZffSyH1RR2snbM="
   },
   "kde-inotify-survey": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kde-inotify-survey-25.08.0.tar.xz",
-    "hash": "sha256-2nVF3AUXWqduXCQyVBgtEhZ+oI1NNF5xfy7VMivvmF0="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kde-inotify-survey-25.08.1.tar.xz",
+    "hash": "sha256-GsU/bQ+mIi5WEY0pfswEaPHStO/qw2W3SLhCJ2GxhTc="
   },
   "kdebugsettings": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kdebugsettings-25.08.0.tar.xz",
-    "hash": "sha256-vt1jQlL/hWIcIkaybWGrGgXtmrGL67+NZY9GOK9faV4="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kdebugsettings-25.08.1.tar.xz",
+    "hash": "sha256-11WvC3g5/xWBsU1OVA0t6yESfeVzwOc0DVKHnsKDK7E="
   },
   "kdeconnect-kde": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kdeconnect-kde-25.08.0.tar.xz",
-    "hash": "sha256-7cbY1bs6q1MgiiKVKO82pbyVm/rsF1ErViFQLR030mA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kdeconnect-kde-25.08.1.tar.xz",
+    "hash": "sha256-ijQL3EinVNEqk48jGjZvMI3iEhYU52KLhqG7+lCdNR8="
   },
   "kdeedu-data": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kdeedu-data-25.08.0.tar.xz",
-    "hash": "sha256-Xvlu7u2UGlzr2XVsbMHd6IimPGd6HGJQtqIoYHC5IGY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kdeedu-data-25.08.1.tar.xz",
+    "hash": "sha256-QBLvmlbLW1N74/w11IfVrVoI0L/H0wnuXEEEQJD82m8="
   },
   "kdegraphics-mobipocket": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kdegraphics-mobipocket-25.08.0.tar.xz",
-    "hash": "sha256-1gxOtDh9YwNqjXNPd8XLt1rqTJ3I7N/s5GsifAB0Fv4="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kdegraphics-mobipocket-25.08.1.tar.xz",
+    "hash": "sha256-GUVhJvTR/QwZoKSE3CfV3YY5m8mhRNerietkebEQySA="
   },
   "kdegraphics-thumbnailers": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kdegraphics-thumbnailers-25.08.0.tar.xz",
-    "hash": "sha256-ufK2zhYqJF43EzBdjKE/K4/6IFlnBatvlLScQJcoWLk="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kdegraphics-thumbnailers-25.08.1.tar.xz",
+    "hash": "sha256-DASOTcGQowqitMYxaxhtlGJBitrSKm41NbQNQIW2ZJ0="
   },
   "kdenetwork-filesharing": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kdenetwork-filesharing-25.08.0.tar.xz",
-    "hash": "sha256-hgnxqvlX2wHBNS5b+iiYdwwrCLClLXOTCHE7Cch0Pmg="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kdenetwork-filesharing-25.08.1.tar.xz",
+    "hash": "sha256-pjrCaauNE2PYig3wgw45t0vAbwpg/RJgYrar29/O2u8="
   },
   "kdenlive": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kdenlive-25.08.0.tar.xz",
-    "hash": "sha256-+GIGufhv5WkxIXI9C7F1D5bClem2x+sf6itAj1bMMNY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kdenlive-25.08.1.tar.xz",
+    "hash": "sha256-TKltKA2zlRD/QsAH2Qifr80UHMYb3dsZAqsmg6NBV/s="
   },
   "kdepim-addons": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kdepim-addons-25.08.0.tar.xz",
-    "hash": "sha256-xqL8leGkPrXcumBTHxPK93TP4pxG3DMTdFuYjkznVDo="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kdepim-addons-25.08.1.tar.xz",
+    "hash": "sha256-99GuLOdpJ4mGbsZ9jfvZhMddAtKaLa4FbfNF+nTR1G4="
   },
   "kdepim-runtime": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kdepim-runtime-25.08.0.tar.xz",
-    "hash": "sha256-QrqZw+yfS+GavmaywZM82kr7p+JkMkiy90FWXfe/VwY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kdepim-runtime-25.08.1.tar.xz",
+    "hash": "sha256-wvQC+TTTIGauPZgXbUHB3pIE0U6QLVAig9gDY3tLOes="
   },
   "kdesdk-kio": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kdesdk-kio-25.08.0.tar.xz",
-    "hash": "sha256-tWbSp216rhcj63gJb/1BSnppGnbKy0R/Xb04SMcx7Kc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kdesdk-kio-25.08.1.tar.xz",
+    "hash": "sha256-mV7QvAenwFVb+dw6h8wCDHQvKMEzK4TCwRe/ROU4AU0="
   },
   "kdesdk-thumbnailers": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kdesdk-thumbnailers-25.08.0.tar.xz",
-    "hash": "sha256-UzyTGQdan83cEn0eRkQsO1mHt9zCV0Yoi4Vy7HFLuLs="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kdesdk-thumbnailers-25.08.1.tar.xz",
+    "hash": "sha256-OJMc5OrksaFnkGaONof+cybPvs2/dHYr/0vZAXbZqx4="
   },
   "kdev-php": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kdev-php-25.08.0.tar.xz",
-    "hash": "sha256-JdBCD8QdsSrLUsAbYsvuEqSq4qcrz49t37zfZoh4x88="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kdev-php-25.08.1.tar.xz",
+    "hash": "sha256-rWR+9BGqiwQa0BmCuIEALxA+OU81ewGFr30gLDuqUAw="
   },
   "kdev-python": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kdev-python-25.08.0.tar.xz",
-    "hash": "sha256-yK8jUo3L+3N9OL9U+ryz7eukSY1W5jjsItH6hVYosfw="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kdev-python-25.08.1.tar.xz",
+    "hash": "sha256-ZauwrfZFbP0ZGsBWm7mYjHtBqJvTciaTd6Ltndb6/ns="
   },
   "kdevelop": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kdevelop-25.08.0.tar.xz",
-    "hash": "sha256-hoLBO62GVDPPk1dCdfPaj+b/cIDuYXhUHFxGy0VgoK0="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kdevelop-25.08.1.tar.xz",
+    "hash": "sha256-ovTH7M0NC8Y/TAc9QHyZGJz3OA72tw9t6bykYpUQrCU="
   },
   "kdf": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kdf-25.08.0.tar.xz",
-    "hash": "sha256-d1/yprkp0L7p8otJ4DrAe2QL63j8ZLOSxyyl/6jPcws="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kdf-25.08.1.tar.xz",
+    "hash": "sha256-qskl5Ec607cXwwwwjxUvBqQdEhA10TXzJF9ku4g/okA="
   },
   "kdialog": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kdialog-25.08.0.tar.xz",
-    "hash": "sha256-d3LN/irMz9pCDGJ6ix9M81rMGQb1FV/CFm7kguEHVaM="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kdialog-25.08.1.tar.xz",
+    "hash": "sha256-Zl+ZpLInAtRT0ITW1JkMshHUAstmwVS992HmrmR8sUk="
   },
   "kdiamond": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kdiamond-25.08.0.tar.xz",
-    "hash": "sha256-t04OkA2mBVZXYTPdqe+A8QpXK+IcDOXaF3KkRSBE4gQ="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kdiamond-25.08.1.tar.xz",
+    "hash": "sha256-J3UwYtiAjkaXon9EeO237+SdFuX+yzLJcaufKJN0hdY="
   },
   "keditbookmarks": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/keditbookmarks-25.08.0.tar.xz",
-    "hash": "sha256-jwbEbljPAeYdhNnrLEaAJNRvIKzpwDGOo3ABwnj9VNs="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/keditbookmarks-25.08.1.tar.xz",
+    "hash": "sha256-4g7jX7tpd6Jy5QEM5xLuMgDqLkLfUfzHF6T4F+B4Bgo="
   },
   "keysmith": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/keysmith-25.08.0.tar.xz",
-    "hash": "sha256-Dl8h6/+yGFbiLf0vqWH10UxcVlqIACoyzh9BF7rWCYc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/keysmith-25.08.1.tar.xz",
+    "hash": "sha256-v0rtoORZk9O9dt7KXtyFIW3bDb3LMJ6/VSDzPRzVctM="
   },
   "kfind": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kfind-25.08.0.tar.xz",
-    "hash": "sha256-jwmkSaqgv92/CSKolUv/KBp+FNU80kN00XHFKnIq6iQ="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kfind-25.08.1.tar.xz",
+    "hash": "sha256-BhVbMJ+6ddzTc6hr1fifCEJUVRaEcMf2m2LwnwXFpOE="
   },
   "kfourinline": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kfourinline-25.08.0.tar.xz",
-    "hash": "sha256-nGE9x7su2bM7qZa35+GKYMlEh3rh3JRyI3JIc1wBRSE="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kfourinline-25.08.1.tar.xz",
+    "hash": "sha256-Gh1wkBJTPz63S3zVSCHFIn0FSEsfDvjLagpIwlfSAkE="
   },
   "kgeography": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kgeography-25.08.0.tar.xz",
-    "hash": "sha256-Su0Hocbmn6OYYDjx0hhq7UAreSzAJEF8DBlYcewCw+0="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kgeography-25.08.1.tar.xz",
+    "hash": "sha256-nFAGjzhETIVSLUGbpxqaVUnKX4aInY9f7wf+ZE7nGHM="
   },
   "kget": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kget-25.08.0.tar.xz",
-    "hash": "sha256-FT4vwhr2GI8vKwuXY0lhkpZtFpQ4L1NmJeHIIHeeSiw="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kget-25.08.1.tar.xz",
+    "hash": "sha256-Z63twusu8k4w8zrZn5VWJjwoxD0cpxgyP+0R0MNm4l0="
   },
   "kgoldrunner": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kgoldrunner-25.08.0.tar.xz",
-    "hash": "sha256-ldzYbperdo/Ozt1aotDCqGqdCweUMFOYeOEeFR+dMqQ="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kgoldrunner-25.08.1.tar.xz",
+    "hash": "sha256-Ygc3f+y+MCQ1xflCZznkiMJWtzpfe+RYvpqFRhpD/ZM="
   },
   "kgpg": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kgpg-25.08.0.tar.xz",
-    "hash": "sha256-w0Pyex0CSpSX1t+BQ5/fxabRMBZyWiJdeh0ZX9sAJCc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kgpg-25.08.1.tar.xz",
+    "hash": "sha256-w6/uR2xh7NMiUCIXzpf6TcwW2rOfd5PDG+K+6KwkVbU="
   },
   "kgraphviewer": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kgraphviewer-25.08.0.tar.xz",
-    "hash": "sha256-9iIvPbDGbeiPURTh7NFYrl0z/T/Mzm4zgIX1/0tlANU="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kgraphviewer-25.08.1.tar.xz",
+    "hash": "sha256-2XJsPmcwOZefLwZ5Hyj/SQKHes1ZcmHwY4P0gQWSMaQ="
   },
   "khangman": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/khangman-25.08.0.tar.xz",
-    "hash": "sha256-bgOVYCNwCDCCUlcXSF+hAwrntOMey5etIDWqPEeIqJA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/khangman-25.08.1.tar.xz",
+    "hash": "sha256-3Ee3iARDZvHncxyurJthwxDbbuf2O3N9PfrGxhLV5UM="
   },
   "khealthcertificate": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/khealthcertificate-25.08.0.tar.xz",
-    "hash": "sha256-mpdDixnFZga0eGy5WeQnt0fK7EF6ySy0D+JsdeSraHI="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/khealthcertificate-25.08.1.tar.xz",
+    "hash": "sha256-YBzt7bUUsxGQiWFG/bUcbuKr5wxKmAlNuDU1qk9hd0Y="
   },
   "khelpcenter": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/khelpcenter-25.08.0.tar.xz",
-    "hash": "sha256-2Eq4wdkySJQhRh1s1VYLKVWEE1sWiYFQRmBTNTARBpo="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/khelpcenter-25.08.1.tar.xz",
+    "hash": "sha256-fVcs+XOnnv55sdEp0b/wHP20BBaDjUIeE8cEow6HIK8="
   },
   "kidentitymanagement": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kidentitymanagement-25.08.0.tar.xz",
-    "hash": "sha256-uMZV52h6iPVbnaCOekxa8TdHFDBmnS7Qa40ZcUX2n44="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kidentitymanagement-25.08.1.tar.xz",
+    "hash": "sha256-6hjbYOdS2fiD4KfT4jxuaJzn6JK9dOH91xW3vT+o+00="
   },
   "kig": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kig-25.08.0.tar.xz",
-    "hash": "sha256-EPXJMXI6NOpuB13wUnERSMKRK8qyzHDTB/YOQDEaPZc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kig-25.08.1.tar.xz",
+    "hash": "sha256-8lphpIG4mlpX3uYWvBuzUEnJrCZzskgLRyPw4MfBX38="
   },
   "kigo": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kigo-25.08.0.tar.xz",
-    "hash": "sha256-oknZEIurpIEw+TZPdXS8d8YLjB1bbVpOF34Fkk8O5hs="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kigo-25.08.1.tar.xz",
+    "hash": "sha256-mZcms9eTk99jEP7tCAP0OKAvD6o5qQn15VjguFMQVP0="
   },
   "killbots": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/killbots-25.08.0.tar.xz",
-    "hash": "sha256-brENCa7KPdb/9N2q6+LIV6KzuRh+GtH3p7bYF9h8bUA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/killbots-25.08.1.tar.xz",
+    "hash": "sha256-aO46vA/3GhzyHFRdbPHxXE9Ws21eNnH5VtsV6EdCN58="
   },
   "kimagemapeditor": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kimagemapeditor-25.08.0.tar.xz",
-    "hash": "sha256-L7BHcNrXC6+m0+1VY15fVlL77FtiVY1ZGW9gFwomzRc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kimagemapeditor-25.08.1.tar.xz",
+    "hash": "sha256-+llyXCRyE1fiF7ENj44n06wpk+kGWIQQLGNSV9F7OR0="
   },
   "kimap": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kimap-25.08.0.tar.xz",
-    "hash": "sha256-SA6Kq/wR1lyjvoq9cUuEioR/mbeAXntqsh3Vai8KI3k="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kimap-25.08.1.tar.xz",
+    "hash": "sha256-eiO7MYdq8UoEZzStsofQrvm9dgTGYbMlxLt9rVF1MnU="
   },
   "kio-admin": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kio-admin-25.08.0.tar.xz",
-    "hash": "sha256-IaV8D3ywxj9OhJe1ZUvmZGVSNLG2NogGVQQNM8IIFhM="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kio-admin-25.08.1.tar.xz",
+    "hash": "sha256-X5+pnQJkkGtXJve8XXENH2Br27if55US9D2tHo1kh28="
   },
   "kio-extras": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kio-extras-25.08.0.tar.xz",
-    "hash": "sha256-Cl3IZcWBC3oM0oDTTUy/iGBDO3imV0F7JFzHHjNlJAU="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kio-extras-25.08.1.tar.xz",
+    "hash": "sha256-qsR1Lyt8l4+25q4OaIpjoQykgxuX2faUfOe0nGSLbNg="
   },
   "kio-gdrive": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kio-gdrive-25.08.0.tar.xz",
-    "hash": "sha256-jdwy0595u7YHptE0rFqh4IYn/udSMznS3J7uK4Hlp9Q="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kio-gdrive-25.08.1.tar.xz",
+    "hash": "sha256-YLv8UfUsBsByoIkLbB6obiFw07amDIFxJ4kdwhRBIpo="
   },
   "kio-zeroconf": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kio-zeroconf-25.08.0.tar.xz",
-    "hash": "sha256-I1kNF3OoC/YVauux+WgKEi307awUh3wrlpe0w6rZE7A="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kio-zeroconf-25.08.1.tar.xz",
+    "hash": "sha256-gFUKu6AE7p21jAcaRpnHaz5s4IPs9sy8JoczpmqHR3A="
   },
   "kirigami-gallery": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kirigami-gallery-25.08.0.tar.xz",
-    "hash": "sha256-uon7k03tRa+9Lte0pbev8tLIDsqTEWhBfW4ElRqDwao="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kirigami-gallery-25.08.1.tar.xz",
+    "hash": "sha256-aPET0axMUDRBmom8rzNE5JnzsifN8n3uDSsNa95u9SQ="
   },
   "kiriki": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kiriki-25.08.0.tar.xz",
-    "hash": "sha256-c71BQUSu2DmBw8ub5bxPq1GlpuK/JuHR5YiYv2pfOM0="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kiriki-25.08.1.tar.xz",
+    "hash": "sha256-OqAcLB8TjIXvMwOFM5msBQXDE2zrWz3uzaGiqELEkUU="
   },
   "kiten": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kiten-25.08.0.tar.xz",
-    "hash": "sha256-p5YSaICOMD7cQSzxzW6FNRH9Hlck1xfD+S6GBfW537Q="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kiten-25.08.1.tar.xz",
+    "hash": "sha256-KlfVcY5yqt3+Nt+F83LNGzK6RIcWN+flXEPMN676lGA="
   },
   "kitinerary": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kitinerary-25.08.0.tar.xz",
-    "hash": "sha256-Y1Uwwx1n/DX19bzfQ/BtiW5HtCPQLfZUbvPF/qHSEsY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kitinerary-25.08.1.tar.xz",
+    "hash": "sha256-ksDUlgadvA3n74w2BlDzNQ0uCm0T7gKBRjPLp/xwA+M="
   },
   "kjournald": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kjournald-25.08.0.tar.xz",
-    "hash": "sha256-Uoezbv3HsSTIHBxqBSM1fWYLXWM7ftwTlIASOsdGFsY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kjournald-25.08.1.tar.xz",
+    "hash": "sha256-WsONCa8XTlGUGxSQgZiLwYnChnJFOq8Z9OOqekgka94="
   },
   "kjumpingcube": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kjumpingcube-25.08.0.tar.xz",
-    "hash": "sha256-ZKZH1WQyMMGRFSGB7fr3HXdiYwXfXVV/BjLfwRQDk9s="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kjumpingcube-25.08.1.tar.xz",
+    "hash": "sha256-J9OQppUvnrJPvKrmojrZozy6WeLmTFL5r+zfK19LI40="
   },
   "kldap": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kldap-25.08.0.tar.xz",
-    "hash": "sha256-EPn0kcUBIZNrsFthb8HfEmKLBwPGUMbtfCxzGFpLVLQ="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kldap-25.08.1.tar.xz",
+    "hash": "sha256-ATl89MTCeiqd4NgevluJ4r0PbjxXgAL6UB2x0LPPcDk="
   },
   "kleopatra": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kleopatra-25.08.0.tar.xz",
-    "hash": "sha256-88uoFgQXMu2RXklB9yjwTvnLMSnzHYRb/o3z9ODws9s="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kleopatra-25.08.1.tar.xz",
+    "hash": "sha256-JwgRU80p/zAEVMobzU2ldUHQelKpdBvNj6vCoJS0vfg="
   },
   "klettres": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/klettres-25.08.0.tar.xz",
-    "hash": "sha256-yuEb51Wz9uX9GzDYMOYeMD3a7tquzIiJgMYQQkv4Msc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/klettres-25.08.1.tar.xz",
+    "hash": "sha256-kDfUlkME4AWCaUFVUsE1nIm+CjSSDy9uwICsAzV/GBw="
   },
   "klickety": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/klickety-25.08.0.tar.xz",
-    "hash": "sha256-gRg/svN+R/todDGUg5zC9vPkJBKWzI3eeG3HOiOYJWY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/klickety-25.08.1.tar.xz",
+    "hash": "sha256-gPJXq5b+lYR/9GPv/hDYcqW9XJbVSooKCeNXdA68ykM="
   },
   "klines": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/klines-25.08.0.tar.xz",
-    "hash": "sha256-t3skWaX0ZGQ50AQ+fTs9fM5Bru/9VnyGudjDJbqUdCA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/klines-25.08.1.tar.xz",
+    "hash": "sha256-IKHFQfPDKnsfihmsV5FG6z3/ML35dh/0an2gTedtNEI="
   },
   "kmag": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kmag-25.08.0.tar.xz",
-    "hash": "sha256-CW1SmriK1vtA50d7/DIjCtZPxxeM5vF78k3aON9wOh4="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kmag-25.08.1.tar.xz",
+    "hash": "sha256-KBsd1ewfuyoeocnWGrcG0ncBYgnZBt2kfyK+tnnnfE4="
   },
   "kmahjongg": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kmahjongg-25.08.0.tar.xz",
-    "hash": "sha256-Ul6Q1i/420mBMfx7HKTL+GEa3+AKFDPyZYvJQ6RaLlo="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kmahjongg-25.08.1.tar.xz",
+    "hash": "sha256-9ZqZG8prCmSPwrZqfctO7ATbMXrc1qP1VPfP8KCL5fo="
   },
   "kmail": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kmail-25.08.0.tar.xz",
-    "hash": "sha256-2l0cEIomJnRuwgXRdfhA5R8jrJLz2lNdulbWRNQdnEY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kmail-25.08.1.tar.xz",
+    "hash": "sha256-T3GRO97OsZWYIplIUwX521aq64kyZskSnhrtnUhYYdo="
   },
   "kmail-account-wizard": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kmail-account-wizard-25.08.0.tar.xz",
-    "hash": "sha256-a3t4+8NwAkMIGTAksnYGa6wrWVfcylrFTCpfYP39nEQ="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kmail-account-wizard-25.08.1.tar.xz",
+    "hash": "sha256-EZ8Yd/wumDkHgu+R5ZcT7ZlSbKWULfR5AUvUBEX3WEU="
   },
   "kmailtransport": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kmailtransport-25.08.0.tar.xz",
-    "hash": "sha256-IJOp52Sw1U1PwGRUM7qfxeOivzbInn0jK403C/tWzLY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kmailtransport-25.08.1.tar.xz",
+    "hash": "sha256-9arWjkbE8eRckT1M/PfQrdCBHkwZGZVdB8BDGsW0gZA="
   },
   "kmbox": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kmbox-25.08.0.tar.xz",
-    "hash": "sha256-0pAUW8fNEUbrELjTlYSL/NpR57Xb2V8DN2gapqtsStA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kmbox-25.08.1.tar.xz",
+    "hash": "sha256-JERYhfqc3GVa9ow5SGZgaKRMVKXm6u4Mt0PcyJJtZ24="
   },
   "kmime": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kmime-25.08.0.tar.xz",
-    "hash": "sha256-hG5uzVGdmaKC9QecnBU/u8PZ5vhpjlqbMfjcz+mI0fM="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kmime-25.08.1.tar.xz",
+    "hash": "sha256-PO0xHMXrp4HSB3MNmZZCRo2t5wJQsiHJ4As/onXkX1k="
   },
   "kmines": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kmines-25.08.0.tar.xz",
-    "hash": "sha256-MZaKR3PaEATzNTR7aPAOuxMtyb0g+PlcDZDdlNt0gPk="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kmines-25.08.1.tar.xz",
+    "hash": "sha256-etGBaQci5eVHv3kwlz6gUln9IEchBdshm15GRMMltss="
   },
   "kmix": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kmix-25.08.0.tar.xz",
-    "hash": "sha256-35EcfjkykP8IfdF7qiIzcmJup5hh01U+byMFixgL+4E="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kmix-25.08.1.tar.xz",
+    "hash": "sha256-o+1rrrNEwXG+Trb5Dn9ZLnggrU7vNFghG56vE1/NhgA="
   },
   "kmousetool": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kmousetool-25.08.0.tar.xz",
-    "hash": "sha256-PxWZUYFHd5D86AZzrEu4m2GCJ1cjGywIcTNYWJ+Dba8="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kmousetool-25.08.1.tar.xz",
+    "hash": "sha256-8nWrTgNIK8csbTnu5r1arWkoZ+rVNYctY23lNfrze2M="
   },
   "kmouth": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kmouth-25.08.0.tar.xz",
-    "hash": "sha256-wP7P/+3uVx+ny1r1nTrBPuErvNR7pQAe0tGfRymeqbg="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kmouth-25.08.1.tar.xz",
+    "hash": "sha256-hm3dHxk27i33uQgX6QUnZV1XDYDNwE1s05GOI0ycOFc="
   },
   "kmplot": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kmplot-25.08.0.tar.xz",
-    "hash": "sha256-tik2ar/8aR+NbCC68luMqzEa2//zNlUZyUfp8jSz8qY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kmplot-25.08.1.tar.xz",
+    "hash": "sha256-GilAbYA7bx58XDUoXvdqRFMirpQJGbi79cNIHimOIxE="
   },
   "knavalbattle": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/knavalbattle-25.08.0.tar.xz",
-    "hash": "sha256-HqgvZDaPX5PKfMrXmGuz8REJa7sZS3JHLzpqAyrEg3I="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/knavalbattle-25.08.1.tar.xz",
+    "hash": "sha256-vk3uI0bT83guZPexN6eKPeax6OD/BK72X2LjI7Xx7uk="
   },
   "knetwalk": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/knetwalk-25.08.0.tar.xz",
-    "hash": "sha256-TLKlEI7UqgaJdEx5D79z46aaWzH8Nkttbt1qOQrh1k4="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/knetwalk-25.08.1.tar.xz",
+    "hash": "sha256-cY4fffK1cfAU6MnGqpt/gwFxZk7hAdxMf3mOx+4umxM="
   },
   "knights": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/knights-25.08.0.tar.xz",
-    "hash": "sha256-5YfubpGkroAyh+K0xEPNY7BPWRKjwasU9DRcVDvXJW4="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/knights-25.08.1.tar.xz",
+    "hash": "sha256-J/XO/opBx8ruSErOPq3xHI9P7DvOVwkuKb7tZ2aEYKo="
   },
   "koko": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/koko-25.08.0.tar.xz",
-    "hash": "sha256-T9sUsdA+dNZWNO70eSX9ISFrtAGdGJIyqYMfq7zfT+U="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/koko-25.08.1.tar.xz",
+    "hash": "sha256-Fsk4rPr8NUKZKzypR7VGouuy2Z7rlKxgpwjo0BdvRco="
   },
   "kolf": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kolf-25.08.0.tar.xz",
-    "hash": "sha256-BpMgkHfb8FL0Tw+yATzm+tcWK4cyRiNnrzT8hc9BIQo="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kolf-25.08.1.tar.xz",
+    "hash": "sha256-pDPTiZBI3xwU6oBzA+FvdmFr4TcTn8hZzJK/Ovh/40o="
   },
   "kollision": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kollision-25.08.0.tar.xz",
-    "hash": "sha256-EdkLVR62vQOwuA3Ir2Fe/YwUlnL7cDSliYA1idJR0tk="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kollision-25.08.1.tar.xz",
+    "hash": "sha256-gl4vz9ptQEVpeUZjP1ze6PjOPNZqR5mKPZ8zMogNLC0="
   },
   "kolourpaint": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kolourpaint-25.08.0.tar.xz",
-    "hash": "sha256-bImydJD42ObPaRFNBW+dlrt716gXcIbHQFX6h1wSPfY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kolourpaint-25.08.1.tar.xz",
+    "hash": "sha256-0D6sv9pW+EwLPkutF0DBkjuREH5oNzKlSQgJC91ivRc="
   },
   "kompare": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kompare-25.08.0.tar.xz",
-    "hash": "sha256-Ky9n65oxCTsdHilXJPDwsM0TJ1ys37hkWQ1fzOi0yHI="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kompare-25.08.1.tar.xz",
+    "hash": "sha256-VfsX+DN993nOzsn0qFtuIlxjBBTGV99R9bJeFY4j4Bc="
   },
   "kongress": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kongress-25.08.0.tar.xz",
-    "hash": "sha256-C3KpuLiF8nMLdPtOC8nOKBLQuS0ebqCJ10yC20SSJjc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kongress-25.08.1.tar.xz",
+    "hash": "sha256-5avU9faGM80OH+s0Z+eeLT/xc8gcg9a1ZZBLHrdC92A="
   },
   "konqueror": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/konqueror-25.08.0.tar.xz",
-    "hash": "sha256-KQpr6KLr5TisMAXnbXlR6fuVvyJF+wy8AHqjzI7KIsA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/konqueror-25.08.1.tar.xz",
+    "hash": "sha256-hR9bNWzX8dQ+ij9DXp7ySdzcLaQ5B9fjCFHDKGHVvuc="
   },
   "konquest": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/konquest-25.08.0.tar.xz",
-    "hash": "sha256-rEtX1+D/orA8KmeUtPSves/ShMvzqLOFWc+PSMhocYQ="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/konquest-25.08.1.tar.xz",
+    "hash": "sha256-urzVGKQUzW7JVANaAWp+QXL6GTkeTBX5TLJ5x0peNuw="
   },
   "konsole": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/konsole-25.08.0.tar.xz",
-    "hash": "sha256-yIC9LIKUN6FCq69Pl+vDhMnywZ8xzCORjEkQByeSdFA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/konsole-25.08.1.tar.xz",
+    "hash": "sha256-YJEf56vhPfzOGm5Pl9pv0SEiREvmq1pNAnjQl0EFPOA="
   },
   "kontact": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kontact-25.08.0.tar.xz",
-    "hash": "sha256-683su90RHqwG7CljR8HS2EfX7wQLJnXb9cSLJTaPJX4="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kontact-25.08.1.tar.xz",
+    "hash": "sha256-Qmpn7DJoGco5FpTL1BSpZ1oBUFw96CYm70AxrOkXk88="
   },
   "kontactinterface": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kontactinterface-25.08.0.tar.xz",
-    "hash": "sha256-vuOm44o2GQ1JRYG93J//lEHkPDHjyZqbubm8rW/7ykc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kontactinterface-25.08.1.tar.xz",
+    "hash": "sha256-3cQ4dQkdzxsUZDwsAe+GwJ4eyDmpvSOfynsBYri/Tgk="
   },
   "kontrast": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kontrast-25.08.0.tar.xz",
-    "hash": "sha256-COKmi9b73AQcAaUjviOzYXXhcakCvYPDM7rG7oc7nRg="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kontrast-25.08.1.tar.xz",
+    "hash": "sha256-Y3bqkWNduOsk3SN5it0lt+cnDwxmSm8P9UP+DLuCQx4="
   },
   "konversation": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/konversation-25.08.0.tar.xz",
-    "hash": "sha256-f7gkJmI0w8y9X07XUbf4lojb/BvLpQoWTTPrOie5Bz8="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/konversation-25.08.1.tar.xz",
+    "hash": "sha256-XNGfjEz/PxSvXeO9ZY1vmUHGiZ4zoE/8AmfrNKFNlTo="
   },
   "kopeninghours": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kopeninghours-25.08.0.tar.xz",
-    "hash": "sha256-lLrkQlnXVmsqfCZBHzIA/EApi7H8ZdSAYKpqIQr8TVA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kopeninghours-25.08.1.tar.xz",
+    "hash": "sha256-PNr79MLDYMo9G2PWsIwLcQftzuCQTa9rb6WJFi6drQs="
   },
   "korganizer": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/korganizer-25.08.0.tar.xz",
-    "hash": "sha256-dMfVe+Ls0AkgxcwbB50z6EnXs28C/kUlnK0zfaW094s="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/korganizer-25.08.1.tar.xz",
+    "hash": "sha256-t+oI0bTfz4gRJ8tvNN8FX9JhyZhglncwN93RpqDWlZc="
   },
   "kosmindoormap": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kosmindoormap-25.08.0.tar.xz",
-    "hash": "sha256-RhURYL/OX4VeTfb+u9+eSIf0rd10V0ndCIiqmhLRIcs="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kosmindoormap-25.08.1.tar.xz",
+    "hash": "sha256-sIRcfkhZH3OaejjM1G5gX5ReDCrwIpi3PRqd2jxQkUY="
   },
   "kpat": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kpat-25.08.0.tar.xz",
-    "hash": "sha256-b0elLwR1MrdTlOhI0J0vaxHwcG3d3o7EvodtDlZ4uho="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kpat-25.08.1.tar.xz",
+    "hash": "sha256-CWVik+BtgriEmuqf5QtCjwP8xC4VyRvcBaNKsY7SF/4="
   },
   "kpimtextedit": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kpimtextedit-25.08.0.tar.xz",
-    "hash": "sha256-ncCOMlGzcctsG4mA0twMvA2rn8EV0IRIlL+NvQ9NFDc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kpimtextedit-25.08.1.tar.xz",
+    "hash": "sha256-Dya+lKL9CBUYHbsLy2U3I5vxj1+dHAsnjm+qVPU07JI="
   },
   "kpkpass": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kpkpass-25.08.0.tar.xz",
-    "hash": "sha256-LuKiX/kPIwJt1ofitirBqQjBxV/faFpCWD1nRyobrbs="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kpkpass-25.08.1.tar.xz",
+    "hash": "sha256-514zmBThJCA7tiBetDXSKD/wgosI0TEIv8Zu9FTPp7s="
   },
   "kpmcore": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kpmcore-25.08.0.tar.xz",
-    "hash": "sha256-pA7Ok5GCdwZl6xqWPpYsHoltBjnX4E/neAtExE+QNWk="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kpmcore-25.08.1.tar.xz",
+    "hash": "sha256-L0n8sVDTuqRR5XDCO+z3+lbZGaN9f8UrrF2fprds92A="
   },
   "kpublictransport": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kpublictransport-25.08.0.tar.xz",
-    "hash": "sha256-/QGQCB9L4XJxHsHg5XAoBbz5wAxzoIpCujeQFnyrqwo="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kpublictransport-25.08.1.tar.xz",
+    "hash": "sha256-6zfwgx18W0N+gNSSGqi08E111K4lMTFzA+rmUpY48p8="
   },
   "kqtquickcharts": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kqtquickcharts-25.08.0.tar.xz",
-    "hash": "sha256-rBlRe9gGdGs+1PnGPtIZuwg7z8YUQmQA0JWcakY4Zyw="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kqtquickcharts-25.08.1.tar.xz",
+    "hash": "sha256-MdnO10J/dI1H1JNzVPIE/d1hPOXo701G1T8yIajy8EU="
   },
   "krdc": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/krdc-25.08.0.tar.xz",
-    "hash": "sha256-J7UPqC9mXPjsXx81c9886xT+BgLjAojxtPipQH6y1uw="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/krdc-25.08.1.tar.xz",
+    "hash": "sha256-E00bAYa2EYg619s068rlRQDGdAUOeG9XiJBChFWCdps="
   },
   "krecorder": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/krecorder-25.08.0.tar.xz",
-    "hash": "sha256-fCg4oMthcfJz+Y8tC5uZCBY+Qm+Ve4r5R1Br6NjiEHo="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/krecorder-25.08.1.tar.xz",
+    "hash": "sha256-rrIvGn22DqK0D75bgOUEpDwqsG9NOa3dh05QiWNcZ/4="
   },
   "kreversi": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kreversi-25.08.0.tar.xz",
-    "hash": "sha256-9dA2UqmEtMT++JNTMOGzAm9vgnnZTvmoyFj7rOCmgXE="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kreversi-25.08.1.tar.xz",
+    "hash": "sha256-FpUrkXcgbfZAk6dQNyabe1mhc4nWpcpg2IhSDqWk2n4="
   },
   "krfb": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/krfb-25.08.0.tar.xz",
-    "hash": "sha256-81PGYDBG/pf9CAhJfUej6xi714EeQ9CMllQUIUSWhFo="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/krfb-25.08.1.tar.xz",
+    "hash": "sha256-Qm/WmrS/R+oOJ1GTysm6VsHy5CGV8hsICSzopZEWFVc="
   },
   "kruler": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kruler-25.08.0.tar.xz",
-    "hash": "sha256-rMSdbnEklY1IyqMBZESwoMiD8k5jtcE/HeZF8Z8gk4s="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kruler-25.08.1.tar.xz",
+    "hash": "sha256-sDY4u4Rklfne0CM20ai3wcRbGOph9fgpnNK6y4o4Kts="
   },
   "ksanecore": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/ksanecore-25.08.0.tar.xz",
-    "hash": "sha256-kkJL2qKFnr5Tci6mY9SmeUhDYdygqxSJI2qXbv/y8ak="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/ksanecore-25.08.1.tar.xz",
+    "hash": "sha256-78u9bueXruA8fZYioVDwtO5kX30IVtN5wklesl4Gl8Y="
   },
   "kshisen": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kshisen-25.08.0.tar.xz",
-    "hash": "sha256-rUN3bVkK9wvNAQOyji2U6OM/GTCkTZEyQRmv3pIZ5JE="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kshisen-25.08.1.tar.xz",
+    "hash": "sha256-nkvYNq9agIgPWfeJs36hh4/noTuLbUNQibxRNHlRu2A="
   },
   "ksirk": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/ksirk-25.08.0.tar.xz",
-    "hash": "sha256-kCEh0bxVeW6Z0ChABY3sKmEzrD9KRjOaRpNJRTYEO0s="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/ksirk-25.08.1.tar.xz",
+    "hash": "sha256-BTKYNqaq8nLvRiXSwtI/gvVlsxt3M9/6VyXUBvTwiiw="
   },
   "ksmtp": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/ksmtp-25.08.0.tar.xz",
-    "hash": "sha256-jyZaBZ4Neje/80GUdAIvCjypUrIYnrXzrPtF3K8zytI="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/ksmtp-25.08.1.tar.xz",
+    "hash": "sha256-RTKnu4mvQ/eTP0R5tWsp76GPTYJi96S+ghfx7RfOaOs="
   },
   "ksnakeduel": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/ksnakeduel-25.08.0.tar.xz",
-    "hash": "sha256-eqJAnPaeKQBJEM8aNrxutkais04/ehtAaz+LBELkGhs="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/ksnakeduel-25.08.1.tar.xz",
+    "hash": "sha256-wud58sk6X4+PdL4e0d2rTBGOUfAZWrYIAr+Lt4qogfI="
   },
   "kspaceduel": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kspaceduel-25.08.0.tar.xz",
-    "hash": "sha256-vCjf8JbKroPlsTIoVNqGS9/dAQifzVE01jIZTkwG7tc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kspaceduel-25.08.1.tar.xz",
+    "hash": "sha256-weDMFJvYQfu3qEPdcK4g15NJir0fVK51xlQBUuLK5cE="
   },
   "ksquares": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/ksquares-25.08.0.tar.xz",
-    "hash": "sha256-5NXJ2VbD/Ld+NoW5fX43ZrWzIyZLl9WyD8oqqv0mk94="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/ksquares-25.08.1.tar.xz",
+    "hash": "sha256-lb4fRxPv0q7IiWDzgrRHSDeitQQZ5eRnEURw2JwI4OA="
   },
   "ksudoku": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/ksudoku-25.08.0.tar.xz",
-    "hash": "sha256-cM2iRDlwg7VKnMsr2ibaySlgT9EbRTLsZG5j4O8Ho6w="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/ksudoku-25.08.1.tar.xz",
+    "hash": "sha256-3zyxXXLGKT3wXOlbZ+fEsp6ojZlNKg3wmyYPHqSC820="
   },
   "ksystemlog": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/ksystemlog-25.08.0.tar.xz",
-    "hash": "sha256-MIOjLkPCV+Sw2RskZcCs30k20xtSFN4dIHsT3gY+2Gk="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/ksystemlog-25.08.1.tar.xz",
+    "hash": "sha256-BNOxnpwgoeqYVMhCwldtVhSpYjVlAWc80fcj7qlugzE="
   },
   "kteatime": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kteatime-25.08.0.tar.xz",
-    "hash": "sha256-CBqJLXiyMORf9WBOyRoloWa/mCWWRO4K0VrwMW2l40o="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kteatime-25.08.1.tar.xz",
+    "hash": "sha256-7gBWUXC7zlcGJ/4BsSVHhSFmEgs9ZIre1EDtwMS2iHk="
   },
   "ktimer": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/ktimer-25.08.0.tar.xz",
-    "hash": "sha256-Iy74Orp0cGujT5azzVuwDdFc4YaQNl2iTqu+692z5Bs="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/ktimer-25.08.1.tar.xz",
+    "hash": "sha256-da6eG+3teVqHRYc1NQ7mQAKsb6OhPnZ4ybrEG5RuH3s="
   },
   "ktnef": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/ktnef-25.08.0.tar.xz",
-    "hash": "sha256-Erxnxhl5KnxN6PYlL4YUyjOsOklMIrv1Co93kJTU5y0="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/ktnef-25.08.1.tar.xz",
+    "hash": "sha256-vntY9lnZCgkbpvGvJ4XEtiW9qvg8HdXPnmuP4PGGeA8="
   },
   "ktorrent": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/ktorrent-25.08.0.tar.xz",
-    "hash": "sha256-TWnrBeu8vupavqK0VhvaqpqzIyUigThq8IABPQ01414="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/ktorrent-25.08.1.tar.xz",
+    "hash": "sha256-tGjC6la9sO0ql9r1/3280lAHC5UOGFzrtjPYfyHsck8="
   },
   "ktouch": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/ktouch-25.08.0.tar.xz",
-    "hash": "sha256-0cpb+HYNGb+gQSh1vNpc25tMDbm7s5xD8dekBCstkdM="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/ktouch-25.08.1.tar.xz",
+    "hash": "sha256-RT7inEVTE2TSCi/fdkPln8vn5Q5eKsH4icdPlkXbLgk="
   },
   "ktrip": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/ktrip-25.08.0.tar.xz",
-    "hash": "sha256-v8rdcQGAnArjceAFBIXGaa0WNkQN0i/DUtuJWpSUYLc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/ktrip-25.08.1.tar.xz",
+    "hash": "sha256-NoB9xmds7IYm/XQ7nqyOWOwaT1FH5hLkYcZK/MPyV3s="
   },
   "ktuberling": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/ktuberling-25.08.0.tar.xz",
-    "hash": "sha256-/DDWiptBaKdRCFsJJSzb1UfGMF3VBdYfGt9q+ts4+ZY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/ktuberling-25.08.1.tar.xz",
+    "hash": "sha256-nJwQkUT9/cNsIOFmMX55/qsrEs+84ZVXQspQilGaHSs="
   },
   "kturtle": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kturtle-25.08.0.tar.xz",
-    "hash": "sha256-cDg92ckt24p1c7bo+G2rDd3gKhl//XLIkj/DoSITXVM="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kturtle-25.08.1.tar.xz",
+    "hash": "sha256-0w+Kcrd9fK8Q6YbKG3lBFBZogcVBwjt/aoepY6RkW94="
   },
   "kubrick": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kubrick-25.08.0.tar.xz",
-    "hash": "sha256-KGQaRkJts+q0p8jxwxnEEgalgVhuP27VRGOMS3+8fPk="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kubrick-25.08.1.tar.xz",
+    "hash": "sha256-271VIZuTzw0EFUQ3RqKHuz7DKwxF2pY7edDmszWdM4E="
   },
   "kunifiedpush": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kunifiedpush-25.08.0.tar.xz",
-    "hash": "sha256-hG22/8fZP2r+p84NWp8QtSeSFXzrWThWVCJ59Bl/NRg="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kunifiedpush-25.08.1.tar.xz",
+    "hash": "sha256-P74BhzZDlXVEy0EVuQ2brf6ucCd0dlh/Nnvb7sWao9c="
   },
   "kwalletmanager": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kwalletmanager-25.08.0.tar.xz",
-    "hash": "sha256-ARC7xVczOS9J0t4zMILSnBkpoQc68neZ9sJ3KJyDWaM="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kwalletmanager-25.08.1.tar.xz",
+    "hash": "sha256-zVLidGqrxSqp55GMaieItPJ3exoZR5sK+TZNT3FKhwQ="
   },
   "kwave": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kwave-25.08.0.tar.xz",
-    "hash": "sha256-gMHy6wZBFIrEJWQYu1gahcFtXh0xRUoczXfCApUxX9c="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kwave-25.08.1.tar.xz",
+    "hash": "sha256-K/ruibKs+y0ZEptcG9j69+HFOh4HEXkl9xHV7IcTfLE="
   },
   "kweather": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kweather-25.08.0.tar.xz",
-    "hash": "sha256-rNjTg6vJcyOggoP1w0UR0FoGtwGTINAklooBzPb+IQY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kweather-25.08.1.tar.xz",
+    "hash": "sha256-i3thgAQ0XFByrUc/zhWZi7HemHJ9xKgQGi1k12UNlao="
   },
   "kweathercore": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kweathercore-25.08.0.tar.xz",
-    "hash": "sha256-G5fpWuyPGTAkSuXEAHEgVhCbPtIvpbaZSDTNcUu+Mko="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kweathercore-25.08.1.tar.xz",
+    "hash": "sha256-glk7w8Cga7XKbgd/8IQ9rF4luxM6U2fCSCpIph7Qgoc="
   },
   "kwordquiz": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/kwordquiz-25.08.0.tar.xz",
-    "hash": "sha256-Czxx/DNSbQYJdtsOHU2Itellpb7xRK0L6CjHg+j0Fn0="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/kwordquiz-25.08.1.tar.xz",
+    "hash": "sha256-tBDu0XPqN6PcM8Uik/5fzG4q8vYxhfkPOZJDPxlbDoI="
   },
   "libgravatar": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/libgravatar-25.08.0.tar.xz",
-    "hash": "sha256-0GECPIsyDW6CteYa7gbuesEP4SQ3pw694Fx1K3q5txA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/libgravatar-25.08.1.tar.xz",
+    "hash": "sha256-LsrbjKcnRxMSu0bd4KlglUxuNQH6YJ/5YnT52xFwYaM="
   },
   "libkcddb": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/libkcddb-25.08.0.tar.xz",
-    "hash": "sha256-5qhXP1VM2SDm+CgBDN6MSq6sWzKQKfdsov5L1UlWJ+w="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/libkcddb-25.08.1.tar.xz",
+    "hash": "sha256-cELk0IzlOoMOtpR6XC98mqXpxgwWNzHaFJ3z6CwzjW8="
   },
   "libkcompactdisc": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/libkcompactdisc-25.08.0.tar.xz",
-    "hash": "sha256-pWNV9nbtzRycFD8Dspz5uXxJzCrpUvpcEAT6sr5QRy8="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/libkcompactdisc-25.08.1.tar.xz",
+    "hash": "sha256-zrn0VzIQbf/ynU9RDGY7eBHDLkUG4ks7xkoP53zZKBw="
   },
   "libkdcraw": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/libkdcraw-25.08.0.tar.xz",
-    "hash": "sha256-RkDRdA27hUh+V6XwemWsqQCT7BB83DJDD+qI++oHl74="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/libkdcraw-25.08.1.tar.xz",
+    "hash": "sha256-tfESztU6drFBS9kEt6x8jZt0NZLiWmxExC3W33sP64E="
   },
   "libkdegames": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/libkdegames-25.08.0.tar.xz",
-    "hash": "sha256-FVeTQ9WwZggRXo6VRzuAvJHeiEGxp5WE9WFakf5X4vc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/libkdegames-25.08.1.tar.xz",
+    "hash": "sha256-VCsvlRxQkcUVfMDy9TuuYa/EeyERXfdEFpW4L6cl6Do="
   },
   "libkdepim": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/libkdepim-25.08.0.tar.xz",
-    "hash": "sha256-Tarod7jRDEvR/nDQ3QLcEy/a/g/2Bicnoy3NiNTv9ho="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/libkdepim-25.08.1.tar.xz",
+    "hash": "sha256-xUikomzrXAnVGrUlgjiyAThXaAVIA9PxNyOIQ42sIIk="
   },
   "libkeduvocdocument": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/libkeduvocdocument-25.08.0.tar.xz",
-    "hash": "sha256-tnOfc+QcXfnuMSARmF91vS50IA54p8uncZWLsfApUXo="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/libkeduvocdocument-25.08.1.tar.xz",
+    "hash": "sha256-+DRaivVM6Od4EHURzPNp4S8v2+ySOPg0B/Z8B1ehZ4k="
   },
   "libkexiv2": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/libkexiv2-25.08.0.tar.xz",
-    "hash": "sha256-m7TlhY810NuoE63jwP9uf+dQsJMNYKf0YJtIyVY9Res="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/libkexiv2-25.08.1.tar.xz",
+    "hash": "sha256-lQs50UK9/c80w5nsk2+5kw7sS4YiPX7hfBAxNZd0a4o="
   },
   "libkgapi": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/libkgapi-25.08.0.tar.xz",
-    "hash": "sha256-Ur8jIV6/y5LvqVYzzW442oxlOHdxtCfok7UXJyVgObE="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/libkgapi-25.08.1.tar.xz",
+    "hash": "sha256-WpP17NRihTFAcXIrBF8XH4CzpeYNH+cOcOW35JeB5sM="
   },
   "libkleo": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/libkleo-25.08.0.tar.xz",
-    "hash": "sha256-IMlVPHZS+LxZlJz0uScRx7DlpIb8SxDYUTRkOQVtK9Q="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/libkleo-25.08.1.tar.xz",
+    "hash": "sha256-apor72WaQpTGEUrCMA/GLcXi0bSOsp7y6tm+WZl9i68="
   },
   "libkmahjongg": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/libkmahjongg-25.08.0.tar.xz",
-    "hash": "sha256-nE590vbrseo95jwoSf0wWm2+ssubIpaSqexaq933aIA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/libkmahjongg-25.08.1.tar.xz",
+    "hash": "sha256-jXMbcT+iXlpE2J+MMoqv5EcPAfdDlHB/ZcoWS/rLnCo="
   },
   "libkomparediff2": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/libkomparediff2-25.08.0.tar.xz",
-    "hash": "sha256-XHh83zO2D22k8pVCODSYJmB8AHP0+bMKas5lgAyaJcA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/libkomparediff2-25.08.1.tar.xz",
+    "hash": "sha256-14DaCGfA4hI/9NQBp7MOB72bMVkYKglJp9SXbX0ki0k="
   },
   "libksane": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/libksane-25.08.0.tar.xz",
-    "hash": "sha256-mUYbE1u1USXKmH1JEaMqTEusM/379xC2SDVRrJYftjs="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/libksane-25.08.1.tar.xz",
+    "hash": "sha256-rUAk47taLpdcSJRdglyJ43+U9/79QLDbU8DV1i39zHo="
   },
   "libksieve": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/libksieve-25.08.0.tar.xz",
-    "hash": "sha256-p+bm9SN33Ad1C9zvg12fzGMIhXezD9/wf/cQYAyx/nY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/libksieve-25.08.1.tar.xz",
+    "hash": "sha256-usfJTWiYpujPIirgMTqttbzU7PvZo+wSEKamaaUxNFo="
   },
   "libktorrent": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/libktorrent-25.08.0.tar.xz",
-    "hash": "sha256-5CK8h+PRToZDo5fztPfRuqPAudn22yCG70NIh1K6Flc="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/libktorrent-25.08.1.tar.xz",
+    "hash": "sha256-heMVChABgPpSZ/VfB0DatkTcc1z9gPdB0pi/vnisFgI="
   },
   "lokalize": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/lokalize-25.08.0.tar.xz",
-    "hash": "sha256-8O9+/ysRzakeQVRyP6spNsEH5GIhX1o93aHkGMXdFRQ="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/lokalize-25.08.1.tar.xz",
+    "hash": "sha256-0QNM7MD1tvuOhp7Mm56G/ZK1XWstKn3fAYYUkmhPMTc="
   },
   "lskat": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/lskat-25.08.0.tar.xz",
-    "hash": "sha256-M+ADGTSW56sX65hLllWhRlYmPKM/WRyeo9G/jxiK8uY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/lskat-25.08.1.tar.xz",
+    "hash": "sha256-wR3/DtyM38QB5pJSoga5wzQb0+neO1PvwPQ0PD05TNg="
   },
   "mailcommon": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/mailcommon-25.08.0.tar.xz",
-    "hash": "sha256-adfwmaEhKzJTperWFA3PrEl1D3n8arTEc3r5h+Blup8="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/mailcommon-25.08.1.tar.xz",
+    "hash": "sha256-Anuv9yEG5C1jVE8yP0WGnsS2rpnnoLAOMNoLwiH3cwU="
   },
   "mailimporter": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/mailimporter-25.08.0.tar.xz",
-    "hash": "sha256-XF0vu+KULyp7G2YNtVvGzaxJ200d1+4AYuwLtZ/8JVI="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/mailimporter-25.08.1.tar.xz",
+    "hash": "sha256-MEvckVW7dKrOyjy3lgi2uA0UlICWgwVWRa2VcOqNt8w="
   },
   "marble": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/marble-25.08.0.tar.xz",
-    "hash": "sha256-b1vxzrwzEc4kOcQkP5CtJJci7fEqlvuSfKYLg+mMfJo="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/marble-25.08.1.tar.xz",
+    "hash": "sha256-GM0cIhzluRbBDYKM4IQhnBXigGo3b1P5lw+2aC1y9Rs="
   },
   "markdownpart": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/markdownpart-25.08.0.tar.xz",
-    "hash": "sha256-sRDQaacbq15UAYsclRljmFYJuXlEX2j01IGP3Q9q9v0="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/markdownpart-25.08.1.tar.xz",
+    "hash": "sha256-qmJCqvrfOYkwY4CuMvEy4g21Wkh9jjdR7Gz65QXjssQ="
   },
   "massif-visualizer": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/massif-visualizer-25.08.0.tar.xz",
-    "hash": "sha256-bygsvPWzw749DwYsjWn0WKQpTIBHIM3EVXb7FOS/E4A="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/massif-visualizer-25.08.1.tar.xz",
+    "hash": "sha256-qej9aulBvF8vVcq2TVjiIp3d/xzkEprKvDgvF19VfZA="
   },
   "mbox-importer": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/mbox-importer-25.08.0.tar.xz",
-    "hash": "sha256-mPyn1pQNQd4h172LOZWWoTaG2V/dRmst09269AVSSHs="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/mbox-importer-25.08.1.tar.xz",
+    "hash": "sha256-LoGGStr2foGAzOhZIAdwyPMGO5VBox9KgYBNPdDUJ2E="
   },
   "merkuro": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/merkuro-25.08.0.tar.xz",
-    "hash": "sha256-Cmsqe1S2R2BJVbI9+Y2jL3eZxsWZ+P1/QD9cWC6Qkhg="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/merkuro-25.08.1.tar.xz",
+    "hash": "sha256-gnxGG/78zp38P3rZ/fo0BxDIvP9asL1w38vk5yY2o8w="
   },
   "messagelib": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/messagelib-25.08.0.tar.xz",
-    "hash": "sha256-XfYLX6Rqe+Ino+VenjuaEvZgmUgY3CVM63Y9x+C1u0Q="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/messagelib-25.08.1.tar.xz",
+    "hash": "sha256-mf6JMo4hR7PIFFJ+ujhRpDPmp3mDhNDkJGm2ge2t2Os="
   },
   "mimetreeparser": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/mimetreeparser-25.08.0.tar.xz",
-    "hash": "sha256-YGMz7M91Lm7kcmDkJ1lmSWlUJdhe1+XhLTMsdYgvlso="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/mimetreeparser-25.08.1.tar.xz",
+    "hash": "sha256-C36Y4cX3EJzq5LHLTd/rD10Ag4fj51YqAg+hS6MTZaQ="
   },
   "minuet": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/minuet-25.08.0.tar.xz",
-    "hash": "sha256-g4rZL1QFishLjLNBGSLzqEiRDjuH87D66+7iWRupd0Q="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/minuet-25.08.1.tar.xz",
+    "hash": "sha256-TV0Q8eWMOP39FeRK5MFkXEVAsRBU6TvwOHAh2GQ9/xM="
   },
   "neochat": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/neochat-25.08.0.tar.xz",
-    "hash": "sha256-lg8FpnbL7ZoGO/nN9T9j9NgX8HoKz1Lt1AGFMg0ySOY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/neochat-25.08.1.tar.xz",
+    "hash": "sha256-mtddJ5t/KFOOgaHsJdG7hnxECcRjbZ0/rL/tIZ716bY="
   },
   "okular": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/okular-25.08.0.tar.xz",
-    "hash": "sha256-jHDESOiqjFXDYjAk7h1wkwiIZypQPEDGCvLecC/+ZPw="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/okular-25.08.1.tar.xz",
+    "hash": "sha256-Z75CocPP2IecNx++gvUBsaJwnudN0Iy9IlPUjCdj7Qg="
   },
   "palapeli": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/palapeli-25.08.0.tar.xz",
-    "hash": "sha256-pdIlKpCWjfvSYuPlfL9cPkMu/PaQjd4UmwRCi+2YbmE="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/palapeli-25.08.1.tar.xz",
+    "hash": "sha256-VHjAEFY6MfzDRYGEuIh2ud8VxegyFswWk0yz+u433O4="
   },
   "parley": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/parley-25.08.0.tar.xz",
-    "hash": "sha256-zlAtpBkMRIhz4lue7yTQZwuPWz05o9IXnFPboJzKLLs="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/parley-25.08.1.tar.xz",
+    "hash": "sha256-a4Z5tGMINFbc8iddLCqz3puAFyoCnfUGBZT6PJkRSQA="
   },
   "partitionmanager": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/partitionmanager-25.08.0.tar.xz",
-    "hash": "sha256-KqBP1PgcwshjJlYr8e/SKI0VtKSEgBvhqdUb1r/Jb8M="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/partitionmanager-25.08.1.tar.xz",
+    "hash": "sha256-G++TeKP4bQwdpU9ELoWg3RyaJDetQYt5aBLcyZMtp5A="
   },
   "picmi": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/picmi-25.08.0.tar.xz",
-    "hash": "sha256-wO2+TaD7x4IjiTo/7By6dYQPCx63NaShC+Qi95u5WaM="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/picmi-25.08.1.tar.xz",
+    "hash": "sha256-tMdUn2bQodgYiLL4yXV0pA/quc+3MHI1dvw3X2qqL04="
   },
   "pim-data-exporter": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/pim-data-exporter-25.08.0.tar.xz",
-    "hash": "sha256-21N+slDbz7hlNDupTsSqJVjrwUJaGIu0FRUFjM2FPfY="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/pim-data-exporter-25.08.1.tar.xz",
+    "hash": "sha256-m06yDaWXEy5xDpviihVVk1zrshOr5tVmvISN/2ED/DQ="
   },
   "pim-sieve-editor": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/pim-sieve-editor-25.08.0.tar.xz",
-    "hash": "sha256-t2N2GUes9YJsNY4sQ5tNqZH5ojt605r7gPNLysRxu70="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/pim-sieve-editor-25.08.1.tar.xz",
+    "hash": "sha256-FGITFU+PkXX6Gx0GQqv9kaYuAFkL2hckbj67oaPYBvA="
   },
   "pimcommon": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/pimcommon-25.08.0.tar.xz",
-    "hash": "sha256-qVn732PsA13cAj/B3lubY8yQvwV0zYk2JCywTy6VPxQ="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/pimcommon-25.08.1.tar.xz",
+    "hash": "sha256-SBdshLbtmvzOODUQuxfGnqY1DCiTE269lqKNWf1zkUE="
   },
   "plasmatube": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/plasmatube-25.08.0.tar.xz",
-    "hash": "sha256-5bjG4jntSD4OdJXjsxE4XhVV/6VTGoMdvtuNjpXbZfI="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/plasmatube-25.08.1.tar.xz",
+    "hash": "sha256-2qxhzninEJbImXHao+5LFoZhsKvFwubYksMANnEADS8="
   },
   "poxml": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/poxml-25.08.0.tar.xz",
-    "hash": "sha256-voEd4npyMw3sZAHo9zS51mCwlP+hxQXoDcgEA+A3Yi0="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/poxml-25.08.1.tar.xz",
+    "hash": "sha256-TT5f9vywvxcEFurv+blT/fqZqbruMhESSFs9+q0u7is="
   },
   "qmlkonsole": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/qmlkonsole-25.08.0.tar.xz",
-    "hash": "sha256-BsuRVVNgedQKaM+OisUtyOaG37aOn7LweMhYwUZcpCQ="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/qmlkonsole-25.08.1.tar.xz",
+    "hash": "sha256-DlCUmKm3bERYc2vSYND2ubTARhMIMT9JhkGC4JcJE/Y="
   },
   "qrca": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/qrca-25.08.0.tar.xz",
-    "hash": "sha256-Dcjso8582FkDZU6aBzyH1EpTYuOgZs7GxA5Dv357O90="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/qrca-25.08.1.tar.xz",
+    "hash": "sha256-qm5N/M6oN0b4J1Ch8n47LtjjXtrTGBJX7k6G4uCqu9Y="
   },
   "rocs": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/rocs-25.08.0.tar.xz",
-    "hash": "sha256-tOjnAjA3ZyaUY0c3B89LJKPZn1+UM8x8LOLl5A3zHIk="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/rocs-25.08.1.tar.xz",
+    "hash": "sha256-7LnnAy6oNg+t6NvvDmLAYmHSwo/niDzo+ioL8tmZKoc="
   },
   "signon-kwallet-extension": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/signon-kwallet-extension-25.08.0.tar.xz",
-    "hash": "sha256-mCiZqFZ+zb5HUwtT/TXBGabOyOrPdJtlmKHZa7ScjPw="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/signon-kwallet-extension-25.08.1.tar.xz",
+    "hash": "sha256-exNtJx8A09Q+ZKDYRQhjwPEYOptFBAd6pj2n9gmeKi0="
   },
   "skanlite": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/skanlite-25.08.0.tar.xz",
-    "hash": "sha256-TXkLjLqg8vGTEYo73dyOzYnoUT7aT5rmGIYt+QNM4Pg="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/skanlite-25.08.1.tar.xz",
+    "hash": "sha256-i+zjny1+q0+fuK6u771jDCrnziW7a2P6j08V0j39nGw="
   },
   "skanpage": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/skanpage-25.08.0.tar.xz",
-    "hash": "sha256-t3VgEMmNUHtiuKX6Q97lClhfK+eM80KZak6AWngxnQM="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/skanpage-25.08.1.tar.xz",
+    "hash": "sha256-UTEiHG/kitN2N5WM6/byZ2MZY843furmC7Zb+Ykfu6A="
   },
   "skladnik": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/skladnik-25.08.0.tar.xz",
-    "hash": "sha256-UwJW5ufE+mWiHxy7NnoqY42u803cwqURgN4iP7G6aU0="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/skladnik-25.08.1.tar.xz",
+    "hash": "sha256-+yDvorhnpC01V14HWKvLuCFFFBIJKsU6FKhSnohmEl0="
   },
   "step": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/step-25.08.0.tar.xz",
-    "hash": "sha256-mUurTQdQz96zrx+S1kU+4XPNSD45KtFwv1JQsjtN3zo="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/step-25.08.1.tar.xz",
+    "hash": "sha256-1a6MJXGPamR1ViEPLUBV3hzNNC07lI8U+eLuJ6tIsVQ="
   },
   "svgpart": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/svgpart-25.08.0.tar.xz",
-    "hash": "sha256-yDZSn1pAFMT5ra19VP2Ffkyznalc7XEOcE1PgNOvDzA="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/svgpart-25.08.1.tar.xz",
+    "hash": "sha256-K+YHbaJHd2aWWcKt9cy7WN4OfpFwi827T1z7TfhUh6c="
   },
   "sweeper": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/sweeper-25.08.0.tar.xz",
-    "hash": "sha256-YoI8OMq9j7t8mkQBRk7dPDP4pPgHQDNGAb9aSEstTcw="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/sweeper-25.08.1.tar.xz",
+    "hash": "sha256-DiH8JwM2++LWtlNb98ZxOXUDRSZjYbmXQBpUgI88BPc="
   },
   "telly-skout": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/telly-skout-25.08.0.tar.xz",
-    "hash": "sha256-Uvl7EP/1UWAV3QzyVPCJPfOSs5LCpCr5G1+VnX/k3jI="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/telly-skout-25.08.1.tar.xz",
+    "hash": "sha256-75AgfeMA8FNnkFmZZ2b00A2M212vU/tbGtKgX9UbAl4="
   },
   "tokodon": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/tokodon-25.08.0.tar.xz",
-    "hash": "sha256-jPNFjwfe8cvN2z5CcHzsHaKANMrO8NvBead6LjXGrmo="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/tokodon-25.08.1.tar.xz",
+    "hash": "sha256-Gp+fG9Lgq9nS+2l5DzNqXX2ZcTrC0Fm1vvGdl7ZCp0A="
   },
   "umbrello": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/umbrello-25.08.0.tar.xz",
-    "hash": "sha256-dVz6eoraFRdhShdaQCk6mC3OTD60c5yjl6QSRxO0/G0="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/umbrello-25.08.1.tar.xz",
+    "hash": "sha256-7RoEU6/PbU3qtw/4ZPSCSKIlOjZcFlq6WLA4rEr2IQQ="
   },
   "yakuake": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/yakuake-25.08.0.tar.xz",
-    "hash": "sha256-Iru6bJeO4msbdDNQHHc/0cO2XEuVoK/Gw3mPCcw7Oxk="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/yakuake-25.08.1.tar.xz",
+    "hash": "sha256-qn3/qFujPshTRFOMZwzQP5z0oL9akCXQPL5Y4f9rVS4="
   },
   "zanshin": {
-    "version": "25.08.0",
-    "url": "mirror://kde/stable/release-service/25.08.0/src/zanshin-25.08.0.tar.xz",
-    "hash": "sha256-FswV8iZX5WkU0WN4MPi3y0ZQBO6KpzkwQ5+X76zHQ0U="
+    "version": "25.08.1",
+    "url": "mirror://kde/stable/release-service/25.08.1/src/zanshin-25.08.1.tar.xz",
+    "hash": "sha256-kxyH9Ep8qW68JN+SLCILbmSwo3QZWSfqjtIoSNarzrc="
   }
 }
\ No newline at end of file
