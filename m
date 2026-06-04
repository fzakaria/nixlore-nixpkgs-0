From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Gear 26.04.1 -> 26.04.2
Date: Thu, 04 Jun 2026 15:15:43 +0000
Message-ID: <527996.patch.2e9f2f88d712@nixpkgs.nixlore.dev>
In-Reply-To: <527996@nixpkgs.nixlore.dev>
References: <527996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527996/commits/2e9f2f88d712e3f089b8c506eb3497fee381a77e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a3535141d3119da7a04ca3bea02881f8bd0f1325)
---
 pkgs/kde/gear/audiotube/default.nix  |   10 -
 pkgs/kde/generated/sources/gear.json | 1506 +++++++++++++-------------
 2 files changed, 753 insertions(+), 763 deletions(-)

diff --git a/pkgs/kde/gear/audiotube/default.nix b/pkgs/kde/gear/audiotube/default.nix
index 0ac2a0f3ce93..1d0c223d6685 100644
--- a/pkgs/kde/gear/audiotube/default.nix
+++ b/pkgs/kde/gear/audiotube/default.nix
@@ -26,16 +26,6 @@ in
 mkKdeDerivation {
   pname = "audiotube";
 
-  patches = [
-    # https://bugs.kde.org/show_bug.cgi?id=520142
-    # https://github.com/NixOS/nixpkgs/issues/520685
-    (fetchpatch {
-      name = "pybind11-ecm-6.26.patch";
-      url = "https://invent.kde.org/multimedia/audiotube/-/commit/273d9b926dfadb1b85a4a0d21c352bd5968ffa1f.patch";
-      hash = "sha256-V5HghJxKYMRZP4vqIhQZeRveOcfpGXwMMEgSM3ZDbUE=";
-    })
-  ];
-
   extraNativeBuildInputs = [
     ps.pybind11
   ];
diff --git a/pkgs/kde/generated/sources/gear.json b/pkgs/kde/generated/sources/gear.json
index a99cfaa64e36..dd0546cd4619 100644
--- a/pkgs/kde/generated/sources/gear.json
+++ b/pkgs/kde/generated/sources/gear.json
@@ -1,1257 +1,1257 @@
 {
   "accessibility-inspector": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/accessibility-inspector-26.04.1.tar.xz",
-    "hash": "sha256-xQ1i3mKLBVt++cTPOgGP0rvR4bZi91aJylGOO0HTYK0="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/accessibility-inspector-26.04.2.tar.xz",
+    "hash": "sha256-zIbBboKd0R8ZDvfTDUR1KeQh2MlA75bsfHPMVapM8sk="
   },
   "akonadi": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/akonadi-26.04.1.tar.xz",
-    "hash": "sha256-E15nG/v0IJ9Kp/AZc4zLt9RnRQlqyDPAQrUC8eW1RTo="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/akonadi-26.04.2.tar.xz",
+    "hash": "sha256-zGZuQVLMgqOwc0vDTJpw774XP+Q6ZYLpBYslp0CvqGY="
   },
   "akonadi-calendar": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/akonadi-calendar-26.04.1.tar.xz",
-    "hash": "sha256-eJyubBwsFrMqj4+aHrlYeiUQWKBx7m7qZtAWdpp1Bfc="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/akonadi-calendar-26.04.2.tar.xz",
+    "hash": "sha256-gwDqiUrNvddJb+/4cOz902hocQSjRC7YKr7wn1jndPo="
   },
   "akonadi-calendar-tools": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/akonadi-calendar-tools-26.04.1.tar.xz",
-    "hash": "sha256-iKYEKPMQFe0JEaZDy5EgrSaH235k7BYPnfYxpiSezLU="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/akonadi-calendar-tools-26.04.2.tar.xz",
+    "hash": "sha256-DXTH+cvZPqTEZerqrqhfsZbffh1pJWW83J+dhArMnU4="
   },
   "akonadi-contacts": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/akonadi-contacts-26.04.1.tar.xz",
-    "hash": "sha256-5juidAWE5mIOkXW0R3rWj1y+CqNpWA4gi0UCwsPaoSA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/akonadi-contacts-26.04.2.tar.xz",
+    "hash": "sha256-GI8PtRx1bBM8A/lcMW8WuUfEkrSYceEdqifQlaUKjBU="
   },
   "akonadi-import-wizard": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/akonadi-import-wizard-26.04.1.tar.xz",
-    "hash": "sha256-ektEztJM6lx2ZrRyUPJZ/zMO1JEiXSl0rLk4yw99VoA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/akonadi-import-wizard-26.04.2.tar.xz",
+    "hash": "sha256-2HYUhh+RJ0Q7QEinbebyM69t7cYS+fYLBIP0fdt3Z8o="
   },
   "akonadi-mime": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/akonadi-mime-26.04.1.tar.xz",
-    "hash": "sha256-XVy+FKIYEB02T9SD2xbxYyQPe24Cx4xyRcjR1XUiGb4="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/akonadi-mime-26.04.2.tar.xz",
+    "hash": "sha256-/K0qS0qz8t7sn48GlNEeliAJKzPgkjpHv0NFaaibrBQ="
   },
   "akonadi-search": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/akonadi-search-26.04.1.tar.xz",
-    "hash": "sha256-KjpAKE+uthwtLxsJ7MgMGETkmBFa2LzMFylDEUG5Xj8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/akonadi-search-26.04.2.tar.xz",
+    "hash": "sha256-FCzkbz2uJi9DJj+AoTulMnZ5EKOeRC/cS5JpOHCDnAQ="
   },
   "akonadiconsole": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/akonadiconsole-26.04.1.tar.xz",
-    "hash": "sha256-fG0O7OOhjx3v2fnld6jrBXhN/cKFQlE9s8yK7oKWGwA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/akonadiconsole-26.04.2.tar.xz",
+    "hash": "sha256-+j1XfEH+s8aoieVZCwQtE4P9gHK41zdLY0tSbg63kLA="
   },
   "akregator": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/akregator-26.04.1.tar.xz",
-    "hash": "sha256-Y1MIHAR2GPjtDiLOUUcVLDJwxha0FB7VA3VZl4fDbPA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/akregator-26.04.2.tar.xz",
+    "hash": "sha256-KysWrS2LEnRd3EpEsoJQVCtgHh5BE5Z6hCU8n/hafno="
   },
   "alligator": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/alligator-26.04.1.tar.xz",
-    "hash": "sha256-df0b6gobipBWFNs9fxfAcsAkYkn1FY3chbfHS1TCtVk="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/alligator-26.04.2.tar.xz",
+    "hash": "sha256-ZQLBdjxDvG5uednDE91npyuHo1cdeb/YYITaDeWRPUA="
   },
   "analitza": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/analitza-26.04.1.tar.xz",
-    "hash": "sha256-wWwDjaBBtRrZADsOOBuF8biUyGyuxDwE/eacf7XhweY="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/analitza-26.04.2.tar.xz",
+    "hash": "sha256-Zum830AFlaA9+txZtF44Cxpsvm+8NSKvDXcu31w17So="
   },
   "angelfish": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/angelfish-26.04.1.tar.xz",
-    "hash": "sha256-Hf1btoFrdJvQrSGqOlP4cKvilkbFbWkhsPgRCY6KWqk="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/angelfish-26.04.2.tar.xz",
+    "hash": "sha256-fpG3Iid8OQlUvW3Dnglc8+oxmpIvRzAR52W5zrshPQM="
   },
   "arianna": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/arianna-26.04.1.tar.xz",
-    "hash": "sha256-m2LzbwtRIFEW5krM3ubxPqA9AL9b6jU/H14073B5v5Y="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/arianna-26.04.2.tar.xz",
+    "hash": "sha256-xKCcvZY+2I8gQnqTVNJ+/zzeB1ulM2fN0sNipUynZtg="
   },
   "ark": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/ark-26.04.1.tar.xz",
-    "hash": "sha256-41VDTrXVBJmQLNsqcSD11Smf7tqq1fSdYpQ25VpmjHE="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/ark-26.04.2.tar.xz",
+    "hash": "sha256-uBxAVUhsmfTyH/IovxJIW8c+jmsAZO3uEEOhGtXR5VU="
   },
   "artikulate": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/artikulate-26.04.1.tar.xz",
-    "hash": "sha256-8PwjZRBMC/iLEJiqF5ttDEzS5FkSSpgCona63PmdOrY="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/artikulate-26.04.2.tar.xz",
+    "hash": "sha256-vxNOGy3zWLoZEgrhJNo3Y2QvAAdCbsPnqXyB0rzGlMU="
   },
   "audex": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/audex-26.04.1.tar.xz",
-    "hash": "sha256-xEyFrphlgr/5y4S1sgS6oG4X0zpdX1xT0nb1MQIZod8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/audex-26.04.2.tar.xz",
+    "hash": "sha256-JzmJHBanjyPGEGc/kODzrrcKGL8zewHz3snKbjWk3xA="
   },
   "audiocd-kio": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/audiocd-kio-26.04.1.tar.xz",
-    "hash": "sha256-yY9kmfjRlr2HFRBWxDHyEmFe2oAKF7edLRTobvMCmBA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/audiocd-kio-26.04.2.tar.xz",
+    "hash": "sha256-U6YITXxKrxJeNywMpb4JR0g7y9dcNSuX+9JM7eNtwtY="
   },
   "audiotube": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/audiotube-26.04.1.tar.xz",
-    "hash": "sha256-eJUhE66bVTpk8f3h7VMvM4cQRrHdQPYmiGOMHxS7IhY="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/audiotube-26.04.2.tar.xz",
+    "hash": "sha256-rwSSFIJjRjUSFchgTnSrdECcyb8wBVZbKigPzVr+05M="
   },
   "baloo-widgets": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/baloo-widgets-26.04.1.tar.xz",
-    "hash": "sha256-aHhWpDkGgK0VhP8u341+7VhXvmpRykhWALUhvYLr3NA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/baloo-widgets-26.04.2.tar.xz",
+    "hash": "sha256-fa8+aCG5mIwXGjFstUdZH7osrKeIGMLaHUCWA+qTwAo="
   },
   "blinken": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/blinken-26.04.1.tar.xz",
-    "hash": "sha256-0JjweIF32nF8V65jeT87sR4g7ih9eI7+uMqlqIWGTE8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/blinken-26.04.2.tar.xz",
+    "hash": "sha256-/mGCsn+jHlsswldkTxzkDLuvUA3hYas0mP46sY4F//s="
   },
   "bomber": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/bomber-26.04.1.tar.xz",
-    "hash": "sha256-PqojS0l/ESbr9BtM7t282n0T0zfC9uXWaAvrRt93kG0="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/bomber-26.04.2.tar.xz",
+    "hash": "sha256-uppzi+IHGa/Ul2BjGSFj26E0iOKlq7dx5wlkjW3BKdI="
   },
   "bovo": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/bovo-26.04.1.tar.xz",
-    "hash": "sha256-5Vt4hUftJQ5BcoLYg9nRMkbI9HUBbyDAPw7S1qWKJII="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/bovo-26.04.2.tar.xz",
+    "hash": "sha256-AIA/3oL8egCisOLWBqS97TEY25M/IOwM3UhMa5Cylho="
   },
   "calendarsupport": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/calendarsupport-26.04.1.tar.xz",
-    "hash": "sha256-M5OOk//nHynT/SdPzgt9HpVxdjvJmnOoBg+GKrPM7bk="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/calendarsupport-26.04.2.tar.xz",
+    "hash": "sha256-dyCnLz9BgIc9QHxWywdtsmgVjyqNINzQZqYV2CheNbk="
   },
   "calindori": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/calindori-26.04.1.tar.xz",
-    "hash": "sha256-/G7duHXAe4Jm4sgIB1a7BRFpksnKNhsfrUsoPUk0A20="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/calindori-26.04.2.tar.xz",
+    "hash": "sha256-F2zNAowKmtxWQH+kFrjvwkZXcJ4eW2XD+UE/GjHdAA4="
   },
   "calligra": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/calligra-26.04.1.tar.xz",
-    "hash": "sha256-GTzga/fcMiWolhEjqhMcJF1JUZFUvwlYBNrK7gYZdoU="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/calligra-26.04.2.tar.xz",
+    "hash": "sha256-y3hzcaViK4QBqxUTbR6/a5wM8O0yyEDDWgjyN01Z7rg="
   },
   "cantor": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/cantor-26.04.1.tar.xz",
-    "hash": "sha256-zoNVd7qq2az0OP79af/Y2kBtnD8Uir7kZycPbYz5ZnA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/cantor-26.04.2.tar.xz",
+    "hash": "sha256-oSJNeArIZX36wPU7/GRarYvufwsr6543MhLJHdL03PY="
   },
   "colord-kde": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/colord-kde-26.04.1.tar.xz",
-    "hash": "sha256-1a94GhvWju7N4TnW1AbxyFu52g8t6io+DXituxkXezc="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/colord-kde-26.04.2.tar.xz",
+    "hash": "sha256-FjHwPbFxKCbQ6G2VDcZQK4xJRrc6OyWgoS2xdHwCnOU="
   },
   "dolphin": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/dolphin-26.04.1.tar.xz",
-    "hash": "sha256-uk2lGS9+RfOS/qp037GP3d3PnbzI+avrP2cOg+2eT1c="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/dolphin-26.04.2.tar.xz",
+    "hash": "sha256-x+kL64zhOuoJFJSufd+r3pmbEpeYallkA4KAEL7Fk0Y="
   },
   "dolphin-plugins": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/dolphin-plugins-26.04.1.tar.xz",
-    "hash": "sha256-7/TgkWPvZ4X6T5MHTzK+fn4rsBc/FqBr36q8OGDwbQI="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/dolphin-plugins-26.04.2.tar.xz",
+    "hash": "sha256-jFPOGbK5EPCH3kIYDANN2cCHWY07FFgVo+unEwBuIuc="
   },
   "dragon": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/dragon-26.04.1.tar.xz",
-    "hash": "sha256-KSpLW1fQYdWA3lvmAdSO5SQktNmyJRStDBU2eTCacmI="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/dragon-26.04.2.tar.xz",
+    "hash": "sha256-V3jqTDBk4eho1V4hZv4990PEr/a14VOyShTxzngCgeM="
   },
   "elisa": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/elisa-26.04.1.tar.xz",
-    "hash": "sha256-KoIS4OQT8N4L8777UByANuA+03sb7mGACL/aFmO4028="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/elisa-26.04.2.tar.xz",
+    "hash": "sha256-xZBFZHFByPWOkiBn8D2xCZVnqERdOkwXIkH2O6ToNYI="
   },
   "eventviews": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/eventviews-26.04.1.tar.xz",
-    "hash": "sha256-OzS6i7tA2XzrtjE24e/t4zA/9MsS4Kc9QbCQ4VdgV3s="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/eventviews-26.04.2.tar.xz",
+    "hash": "sha256-0dCxvBe6uIC9fpHBZw251BFI8ZscL5K387qMIS+PUUk="
   },
   "falkon": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/falkon-26.04.1.tar.xz",
-    "hash": "sha256-1MbpYbTY4n1cxnBnPRoFcdlT0i01ruhYV9Vnlj8k2RU="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/falkon-26.04.2.tar.xz",
+    "hash": "sha256-j5puNlC27j4iZkz9eCBxSKt785xKQhGT9pzVu8zYGeI="
   },
   "ffmpegthumbs": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/ffmpegthumbs-26.04.1.tar.xz",
-    "hash": "sha256-3zj2eC8C9KlBwlvuft7iL0iGUQnidBnFmbcdFVpX9P4="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/ffmpegthumbs-26.04.2.tar.xz",
+    "hash": "sha256-hloZBLH2ZMcRiXZgPjj/ywpYc3gtQOtoQmh2ejA9jUg="
   },
   "filelight": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/filelight-26.04.1.tar.xz",
-    "hash": "sha256-RmHMRuT4nMxqwTDJw74u7tBZh4GoDd2kKMbe3PSfjAM="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/filelight-26.04.2.tar.xz",
+    "hash": "sha256-6Mj2hoFDY9MhEH/HDbHTTq7T11e7eXZ8Q+eXbAi9b/g="
   },
   "francis": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/francis-26.04.1.tar.xz",
-    "hash": "sha256-KUMqKgJPRZKa+pkfDiOBAx2FLTH1B5W5aE+WeVIbrd4="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/francis-26.04.2.tar.xz",
+    "hash": "sha256-XGqsqegcsr8XCZLVB7khrl8Tzh1l4hLQUvE8GxLegE8="
   },
   "ghostwriter": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/ghostwriter-26.04.1.tar.xz",
-    "hash": "sha256-++K6hRzXHtZL0vhvxUTAK8BlR93Eyc7JodZYxd4V4aM="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/ghostwriter-26.04.2.tar.xz",
+    "hash": "sha256-TTtuV1eYQ6HdUNCdNEZnwHsVEfTc+Cdk29Zh0oiJ1dw="
   },
   "granatier": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/granatier-26.04.1.tar.xz",
-    "hash": "sha256-1yu/XHu9u9v1NRlgwgfwtSvHjoxXzsv/aHOKsJXDLhU="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/granatier-26.04.2.tar.xz",
+    "hash": "sha256-//GAMg2If6Gh7CUnRjFvXXX/U/ulmfGduWqGdACjsKI="
   },
   "grantlee-editor": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/grantlee-editor-26.04.1.tar.xz",
-    "hash": "sha256-1vYp1Yz2soIMkTkjdttVJVznD/gBN1qNlDUywamK6lU="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/grantlee-editor-26.04.2.tar.xz",
+    "hash": "sha256-EoU2GfKo9D1NZgaO5YraK7ab/kRNVdrGoLhEhwrEgP0="
   },
   "grantleetheme": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/grantleetheme-26.04.1.tar.xz",
-    "hash": "sha256-1lRHrYGSvPrTulyElwftwp9y2D9ooCXCBc8o/Ywl/U8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/grantleetheme-26.04.2.tar.xz",
+    "hash": "sha256-qRgwcZqLPk1SzsaVzT/CjwFCmDKB3PI/yWSiOOHTErc="
   },
   "gwenview": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/gwenview-26.04.1.tar.xz",
-    "hash": "sha256-R8jW2Xwew8boE430sjP34ffryG07BL8LQxlt6kMKA70="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/gwenview-26.04.2.tar.xz",
+    "hash": "sha256-FQtgF0Hx/POq5ej6bb0oroOv4+CRSh6RyE76VTEtmmk="
   },
   "incidenceeditor": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/incidenceeditor-26.04.1.tar.xz",
-    "hash": "sha256-QBshUqupMYxJxCAi8yqeosWS2l2z8RxQrpPTGfU72Uw="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/incidenceeditor-26.04.2.tar.xz",
+    "hash": "sha256-rT2k3VOkfwcsFuJ3/juEGtDj3d8pkGz5SS/vMu5+tmQ="
   },
   "isoimagewriter": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/isoimagewriter-26.04.1.tar.xz",
-    "hash": "sha256-eAbX9v07mZYgZfrDv88KA226GdXDsunJwGpax/Ue1uM="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/isoimagewriter-26.04.2.tar.xz",
+    "hash": "sha256-snFmV4kYYWjqY12m+UFmAZjVm9vNQQRueDlH2AtboIg="
   },
   "itinerary": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/itinerary-26.04.1.tar.xz",
-    "hash": "sha256-7LaAoer9cPkjyoun+6ROSAu672chKZ082g/8zi3RnIM="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/itinerary-26.04.2.tar.xz",
+    "hash": "sha256-L0n9CqgQ4aW/4yFRgoF+nyQgrIzbmTgIiXdot04IIIM="
   },
   "juk": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/juk-26.04.1.tar.xz",
-    "hash": "sha256-F5xSD/umshfcr6SEhLv/IfqnDHRWvf29uvYGDMpk5s8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/juk-26.04.2.tar.xz",
+    "hash": "sha256-DTIaDMR7jUAkSfvXAeKjJPMklOrX9co3U6QIncbW3iA="
   },
   "k3b": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/k3b-26.04.1.tar.xz",
-    "hash": "sha256-CYRS7+dxBMqx89PvSJZux7/Iu1K8Dn9X26LiiPslJyo="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/k3b-26.04.2.tar.xz",
+    "hash": "sha256-CAwUTVN3CNyGQEXWKtxyAGzxvcYd8L63VEb8+5Dbwuo="
   },
   "kaccounts-integration": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kaccounts-integration-26.04.1.tar.xz",
-    "hash": "sha256-AUoHnOrXgpLcgw+4Wk5r9TncpOXX9nSY1uouAEjGw1I="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kaccounts-integration-26.04.2.tar.xz",
+    "hash": "sha256-f7u1uLAJWIsRS4T0xZE7PkKfsAT5rXzhu9hWRTDfnpY="
   },
   "kaccounts-providers": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kaccounts-providers-26.04.1.tar.xz",
-    "hash": "sha256-1QvD4U01kcyeI0VMt4nVFOX0ei6G5lAO6A3htuc+ubc="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kaccounts-providers-26.04.2.tar.xz",
+    "hash": "sha256-DT8nj/rIivLbTHun2cq0YiouGduzn70UTx2qEHXK+KA="
   },
   "kaddressbook": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kaddressbook-26.04.1.tar.xz",
-    "hash": "sha256-G59vePYKMEQWSmsLf65algiSWWnYxxVBph2Eq208qis="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kaddressbook-26.04.2.tar.xz",
+    "hash": "sha256-z+Yjt0Jz98bKV23LalnKpgWqyswQCz/E4atUM/z4rHg="
   },
   "kajongg": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kajongg-26.04.1.tar.xz",
-    "hash": "sha256-oQEZX0zETDnduQObruTboOGExc3pd6zvAgezelT8jYE="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kajongg-26.04.2.tar.xz",
+    "hash": "sha256-BvoChpuKIGPI0p086lrv1INF6l+tyCV7sESD+fKImGA="
   },
   "kalarm": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kalarm-26.04.1.tar.xz",
-    "hash": "sha256-RcFEOYs4DwNCQVmoMz9Q5/Z+gFjAuu8bYF5bt/UDbpw="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kalarm-26.04.2.tar.xz",
+    "hash": "sha256-4d9FCuFDa2M4G3V2bSOyrwHyOV6O1tRfvfwWCxXpJTM="
   },
   "kalgebra": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kalgebra-26.04.1.tar.xz",
-    "hash": "sha256-k8FO9Z2hNpySTBNbnf7I/yLO5B5plOoHP/RcUKBzIi8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kalgebra-26.04.2.tar.xz",
+    "hash": "sha256-fDPRQ2+Orew9/ZqfNO1mXB4pirhAuSgjujrAG1ngM4c="
   },
   "kalk": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kalk-26.04.1.tar.xz",
-    "hash": "sha256-pEx8Zs2PS8KA5cIxdYfPOP63lP/+7Q0fV5I2kzYaF+U="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kalk-26.04.2.tar.xz",
+    "hash": "sha256-Z4IVoDO8E6MAdTBKTDRPJZ1cBy0Vr1efoKp0SW56n2M="
   },
   "kalm": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kalm-26.04.1.tar.xz",
-    "hash": "sha256-lyf48wELKwyOkBvrBMGI99H4Nu/qCWB8dHAbHUxeCwM="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kalm-26.04.2.tar.xz",
+    "hash": "sha256-DxVBEhqH3dUYKld1RVCLCIai/H1zMC45+9up+/qII6Q="
   },
   "kalzium": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kalzium-26.04.1.tar.xz",
-    "hash": "sha256-ST+RXYXnacsYlTm+u1J60+v8PZodk4ZEsGQ2zg+/wAY="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kalzium-26.04.2.tar.xz",
+    "hash": "sha256-Gd6vgxqRFoueaiDerh1njBSaUxKpOR0mGvQO8sHroKY="
   },
   "kamera": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kamera-26.04.1.tar.xz",
-    "hash": "sha256-2Y3l58V6bD2GJdWz2EoWyZWY6RqZPE5KqU3OO6Lr8Mg="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kamera-26.04.2.tar.xz",
+    "hash": "sha256-cxZvC9Y4pAsEFxXhGsofrGBt+8ZUpBPvyo+GTAbwTq8="
   },
   "kamoso": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kamoso-26.04.1.tar.xz",
-    "hash": "sha256-tzrNLctE2Jydtntgnw4TDksq+6nhcC2Ne0lEGHkyZwU="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kamoso-26.04.2.tar.xz",
+    "hash": "sha256-StZL2moHQnky3yLwEV57paxYjzMztWkI5xhxchIoRI8="
   },
   "kanagram": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kanagram-26.04.1.tar.xz",
-    "hash": "sha256-455+u+7g3OgiM057bqLxMUgmKZtz6v8xc+87V1TiIGU="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kanagram-26.04.2.tar.xz",
+    "hash": "sha256-c6HVBW/QDxN7rCNMthjSSo8+S9ox0D/sAIm7k94Gmrk="
   },
   "kapman": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kapman-26.04.1.tar.xz",
-    "hash": "sha256-ITfF6vAQ/5Q16NdXaOXBgI+USTM1PR6TBDQ/GLyRvq8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kapman-26.04.2.tar.xz",
+    "hash": "sha256-wDNiqXm+H8TO0DzfeuTMFph8/XzL8r8fOxBU/RkQ+YI="
   },
   "kapptemplate": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kapptemplate-26.04.1.tar.xz",
-    "hash": "sha256-b63pTu2WRfhjCPyiT4/D8xeEWqm5wOsivZe8GHt6TRs="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kapptemplate-26.04.2.tar.xz",
+    "hash": "sha256-/QZU+GvV6HMecJt8CHFttAFo39HSs8Z256X9CR1rrp4="
   },
   "kasts": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kasts-26.04.1.tar.xz",
-    "hash": "sha256-pZdBYX8ecIFGxeNEIG/6wAUSVcGAMfCWMYhoBP20h8Q="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kasts-26.04.2.tar.xz",
+    "hash": "sha256-+n+Ypo+FbZPU5HmrA0TCGbOu2Xee/xw838q0gyOmpJE="
   },
   "kate": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kate-26.04.1.tar.xz",
-    "hash": "sha256-dMzh3H9Iim4fCkQSq+W8Qu20UGtBjC+UC37RElgCIZg="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kate-26.04.2.tar.xz",
+    "hash": "sha256-8TilsCK2ygViuQO+p7KnlLtrsYuIqSd//K9Bi5tJAY0="
   },
   "katomic": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/katomic-26.04.1.tar.xz",
-    "hash": "sha256-HbaDPlyIS+wr9MBUQ6BM8+TEfzHd3LMctv53Vo0JR3s="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/katomic-26.04.2.tar.xz",
+    "hash": "sha256-1JpCuHnxcGXZGPlIr6G6ejN/7k/wo6nvj4vI+vIJDKo="
   },
   "kbackup": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kbackup-26.04.1.tar.xz",
-    "hash": "sha256-WE1PgM7ZBpd5m+yN3PPPscwiXo7GV2ziOXiETQrLMhk="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kbackup-26.04.2.tar.xz",
+    "hash": "sha256-dcN8sZ7gs5sTj+gA2N5Eza1QZ0E/jmslHbJ3jFK1QLQ="
   },
   "kblackbox": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kblackbox-26.04.1.tar.xz",
-    "hash": "sha256-7Ab6JZ3uLhjqsxFtiQwYbfLbnEWdyMHrMRaiw2LWK38="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kblackbox-26.04.2.tar.xz",
+    "hash": "sha256-CvgC+4OvSFfthIBkDlpLyWAN88qQpoj5WCJjhW7ILeY="
   },
   "kblocks": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kblocks-26.04.1.tar.xz",
-    "hash": "sha256-fttI6rxvDFx2oSgXKV8WFE6s5HLqWqfoICZ8iyPnQ94="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kblocks-26.04.2.tar.xz",
+    "hash": "sha256-sWqo9soTLP/k7NgAPegHwXhxEkWwMCHqWs00h4TsYmM="
   },
   "kbounce": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kbounce-26.04.1.tar.xz",
-    "hash": "sha256-7Lmvbol1cZw5N8U3KZwnverlDn+rVURJgA0EoU/pzbY="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kbounce-26.04.2.tar.xz",
+    "hash": "sha256-2Br63kjzPuDrdBAf2BJjtNTxnVw6NnjZR6H7ysbRXo4="
   },
   "kbreakout": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kbreakout-26.04.1.tar.xz",
-    "hash": "sha256-AWcpmvlDAPLFKN/vWrHwOTm2HOd/kW8Rg7a+J6xrxtY="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kbreakout-26.04.2.tar.xz",
+    "hash": "sha256-sHA4aosOta4rb3vIYqzr1nDFDp7j+mSnEciDl+Ok5XA="
   },
   "kbruch": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kbruch-26.04.1.tar.xz",
-    "hash": "sha256-gqWS1utC4Z1YiESvExo7ak7BeWVtSPka4m1w/+IgXas="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kbruch-26.04.2.tar.xz",
+    "hash": "sha256-r4FDC3A+3HAJGlB/kRzmY3e8cg7tPojngaTOi50ds0M="
   },
   "kcachegrind": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kcachegrind-26.04.1.tar.xz",
-    "hash": "sha256-ezWvsKeW59VMH7BpQLWN5gqo7re63sahTrhIrdcHLc8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kcachegrind-26.04.2.tar.xz",
+    "hash": "sha256-iaTufsiwdQBnzG4YJuqxhcuX3WsbnrzATlUosF47cHg="
   },
   "kcalc": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kcalc-26.04.1.tar.xz",
-    "hash": "sha256-i1D6ismzz9Vll0kvLGu90Gx1L1+d/u1whxCSStYLwiw="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kcalc-26.04.2.tar.xz",
+    "hash": "sha256-298p2xd02ITi1+5UPGuRnND1eNvVF6RJp5S/hUUJsw0="
   },
   "kcalutils": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kcalutils-26.04.1.tar.xz",
-    "hash": "sha256-v1SSWD9OVvfBqY4yMV5Q3vTfAdqltd4SgS2FFQx8dyU="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kcalutils-26.04.2.tar.xz",
+    "hash": "sha256-UVww9zVyVeItuYhww3lWzDFd8U7LGKsPR4GyGfIf97w="
   },
   "kcharselect": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kcharselect-26.04.1.tar.xz",
-    "hash": "sha256-morwFIufFob2o8l0b1U+zYEH44asrK7TQBiyUmnN7B0="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kcharselect-26.04.2.tar.xz",
+    "hash": "sha256-Tk4QN9oX4zdKg2FQicuaUZNWdaLrJAn/Iq2Y91eP3W4="
   },
   "kclock": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kclock-26.04.1.tar.xz",
-    "hash": "sha256-BEaLyPDw3al3Sv80zh3PpDA6JZvd6uyFuy3hB9u98Y4="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kclock-26.04.2.tar.xz",
+    "hash": "sha256-n1yZhGIxbfRWp+lBOwOTAAA/Qh5yrUCzs5PkP2yVhVg="
   },
   "kcolorchooser": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kcolorchooser-26.04.1.tar.xz",
-    "hash": "sha256-JVz+ojtIJTd9cw7Ke3FbAmXfjqHac5Nns6wMVO/7SE4="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kcolorchooser-26.04.2.tar.xz",
+    "hash": "sha256-xFQBhwdxylz7YMpHeZdcCNSQyJ3Qw3bTcWs5AP0z3G8="
   },
   "kcron": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kcron-26.04.1.tar.xz",
-    "hash": "sha256-7oPypwp6WIgqdanpiSBZF+6NhysBxXKhQOzECUs99F8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kcron-26.04.2.tar.xz",
+    "hash": "sha256-BKNzJBjfHpjg1RdDrtVFK2iQFiCDGY7qqrgSibY7mhM="
   },
   "kde-dev-scripts": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kde-dev-scripts-26.04.1.tar.xz",
-    "hash": "sha256-QpRxpsFr5WhgH5c1wYEL3lErFt2Es3qMYaUXjcHtPbI="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kde-dev-scripts-26.04.2.tar.xz",
+    "hash": "sha256-tSvhG14XSbPsQKBk7N69JoLAqzXqNMnh8U/94IyTuNo="
   },
   "kde-dev-utils": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kde-dev-utils-26.04.1.tar.xz",
-    "hash": "sha256-TedQY41jArjSC08lbXhbuyKmmxUTmKI++7rDAQQ0XaA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kde-dev-utils-26.04.2.tar.xz",
+    "hash": "sha256-9JmmdrFl7rzDhEithfgZkRwfRi1PabwepzQ4CVo2IBA="
   },
   "kde-inotify-survey": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kde-inotify-survey-26.04.1.tar.xz",
-    "hash": "sha256-M9BArWMlFpnQwCC0OQFAVOVsLSTmGRiQoyfBf+wjBJk="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kde-inotify-survey-26.04.2.tar.xz",
+    "hash": "sha256-zvhBJr+svzG97qQFvnrTo3zx9b5VTSDoK2HeHpETaIs="
   },
   "kdebugsettings": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kdebugsettings-26.04.1.tar.xz",
-    "hash": "sha256-ffyBKREqqPEOpqcwAOelTTcg7gi4zYoaoN0PwkP7TN8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kdebugsettings-26.04.2.tar.xz",
+    "hash": "sha256-1FnX0hjhnvnJ8EOb8OQJ1e/7kA77MNzIKf+b1JQzv3M="
   },
   "kdeconnect-kde": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kdeconnect-kde-26.04.1.tar.xz",
-    "hash": "sha256-xYJ34WyqyeRAIRzoLNB8qHTW9H696ljETSN7W4TjpTg="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kdeconnect-kde-26.04.2.tar.xz",
+    "hash": "sha256-RaGXovLn5ADmz0LzUc+SygaAfxAj8XN48SijMUx/wXY="
   },
   "kdeedu-data": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kdeedu-data-26.04.1.tar.xz",
-    "hash": "sha256-czDBksyVvyW1jMRCvB6rin6YHLTCkDywJIfpnJ3npBo="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kdeedu-data-26.04.2.tar.xz",
+    "hash": "sha256-vn4moU7JEFP0B3CatI7f/pxDfTdL6/DK3BDZ/TGylyI="
   },
   "kdegraphics-mobipocket": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kdegraphics-mobipocket-26.04.1.tar.xz",
-    "hash": "sha256-3jU4NzFEAvSYOJMiZIOoipAmJmtT3fZLB+8jTRSf970="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kdegraphics-mobipocket-26.04.2.tar.xz",
+    "hash": "sha256-EYgZOJ79LSVOTmWG/Qhv88QGEZnXeoc0kM0syMdh45o="
   },
   "kdegraphics-thumbnailers": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kdegraphics-thumbnailers-26.04.1.tar.xz",
-    "hash": "sha256-aE/nyL1gC5mQmQj4FhiZQKPkuPzzFR5S23mDQvUpwgA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kdegraphics-thumbnailers-26.04.2.tar.xz",
+    "hash": "sha256-gtfYrmNFvc5Ws5Vi5nPGkySjJSujrldeYJS/gQyEpG8="
   },
   "kdenetwork-filesharing": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kdenetwork-filesharing-26.04.1.tar.xz",
-    "hash": "sha256-dmZSGcZrpxE38AY0A2QnAokDzBRiJtPSyTOqw9Iy51c="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kdenetwork-filesharing-26.04.2.tar.xz",
+    "hash": "sha256-0FtDgI3Y3gyLNq1vdq9EetdSXJw3+8KWn3LfxKXEcSo="
   },
   "kdenlive": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kdenlive-26.04.1.tar.xz",
-    "hash": "sha256-/VFagn9m9eLI1gJyAB6ZP7luvM98fSH3itsW/yEFMKw="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kdenlive-26.04.2.tar.xz",
+    "hash": "sha256-Jy2/gfxLhdJw3tvji8V/03VAuBK6o/K0hTUDHyw3qxg="
   },
   "kdepim-addons": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kdepim-addons-26.04.1.tar.xz",
-    "hash": "sha256-HOvmQLmQ6dJVCfTLlOyOTV/bqaqRn8U66HLBiwyIjak="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kdepim-addons-26.04.2.tar.xz",
+    "hash": "sha256-7mlADOvS7ksuGfWlcbvK8SheVxchV1aFIVTAgJyBwD4="
   },
   "kdepim-runtime": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kdepim-runtime-26.04.1.tar.xz",
-    "hash": "sha256-IsloN5K3ptU2tUWv3FK7nvfQvXtLAb59XP1Qx9vFC80="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kdepim-runtime-26.04.2.tar.xz",
+    "hash": "sha256-XhoTsWV50ly0pmJFqere88jXfth2aaVLtSFc10p7Jhc="
   },
   "kdesdk-kio": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kdesdk-kio-26.04.1.tar.xz",
-    "hash": "sha256-cxsERHdf5nIZEE7QByJFZ4WPW+8reJr5co9u1UuivI4="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kdesdk-kio-26.04.2.tar.xz",
+    "hash": "sha256-IYAkMnZ6RiCFRL83oAgRzjNGPPOpN4yo7OC4jqrGeZQ="
   },
   "kdesdk-thumbnailers": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kdesdk-thumbnailers-26.04.1.tar.xz",
-    "hash": "sha256-k8v3DbP0/29IWYsOz4Lt37AIfgCpK+eLVhnItkiQd6Y="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kdesdk-thumbnailers-26.04.2.tar.xz",
+    "hash": "sha256-Zg4s3j3HknWrTRJ2xSxHq+AFJbXlZzAe6VitTC3DxTc="
   },
   "kdev-php": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kdev-php-26.04.1.tar.xz",
-    "hash": "sha256-JsZg4OJ7I0YOlACkuR/nMPsu6NyKwwDcriN0oZBhTYs="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kdev-php-26.04.2.tar.xz",
+    "hash": "sha256-rTNpN7bhSKhI1XlOowDn8oQmzzXQzqY/WnKMK5atmLk="
   },
   "kdev-python": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kdev-python-26.04.1.tar.xz",
-    "hash": "sha256-+tUU1wgdJMj21LJnPB1hIWdmV9QLtJbMGBRSywUiaRA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kdev-python-26.04.2.tar.xz",
+    "hash": "sha256-AC1TjWIGeJHnuoTI0i6tvi52nfP5oyBb6RfAaB1dVeA="
   },
   "kdevelop": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kdevelop-26.04.1.tar.xz",
-    "hash": "sha256-yTVOj54qiB62ZMFjVb8jQe2DdHdxz6OyPusXAdz3SGs="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kdevelop-26.04.2.tar.xz",
+    "hash": "sha256-7WpcbUuaVbQzoaZttpcE4x10InnE52fZ0+jH3hqcXzc="
   },
   "kdf": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kdf-26.04.1.tar.xz",
-    "hash": "sha256-ibCyDDcKQYIqIdxIQiLxRJ2nzeInJGh+cvtsclvFtfU="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kdf-26.04.2.tar.xz",
+    "hash": "sha256-9ojym3Qh710GNcNHldd8Mtr7b4PRaDrh63FC/QNPfZc="
   },
   "kdialog": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kdialog-26.04.1.tar.xz",
-    "hash": "sha256-ZHFOo+aLIHIj44Z1h5Ztav9X8eLvKCsfCXhsT0JErgE="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kdialog-26.04.2.tar.xz",
+    "hash": "sha256-Un7P1KmvGQePVfV1iXeCHbzvR6G0lrGhtoDWgSKK3m0="
   },
   "kdiamond": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kdiamond-26.04.1.tar.xz",
-    "hash": "sha256-iUMpv3KtPLGHLNUFSVhmVMdZRbPwJdndaBntQFeknOA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kdiamond-26.04.2.tar.xz",
+    "hash": "sha256-yAhVUCFiuFZ/pG9bZoO9c+qmJfuKm+uGpSSuQJWmsY4="
   },
   "keditbookmarks": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/keditbookmarks-26.04.1.tar.xz",
-    "hash": "sha256-YQuU1TiJSkmWGSfeuWsIP1W1YADBdK34O2MwWH1QYFo="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/keditbookmarks-26.04.2.tar.xz",
+    "hash": "sha256-X+9YNcDn/arh4y3DQtN/LtQ4Xg21DJFjlThyuNr3lYE="
   },
   "keysmith": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/keysmith-26.04.1.tar.xz",
-    "hash": "sha256-5e6d9RBlnvsVA1CiT7b6jENjGg7WNc8fFKZoljg6shs="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/keysmith-26.04.2.tar.xz",
+    "hash": "sha256-X01kNi8srfvLEYosiL1jJxB2nz38n7BflM1g9z2fqZ4="
   },
   "kfind": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kfind-26.04.1.tar.xz",
-    "hash": "sha256-8m/MxGUuWT3McNaI8EKkl1GTuVU2L/fCFEIIyxEwmA0="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kfind-26.04.2.tar.xz",
+    "hash": "sha256-KQIRCJCp3ZagF+cfrpsMKK5TyUa5d/P/X1OzDokytVM="
   },
   "kfourinline": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kfourinline-26.04.1.tar.xz",
-    "hash": "sha256-Fsq5A5P3WrifCYLH7+P+/dnNzVP6FUbXWvcdYfZoMNw="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kfourinline-26.04.2.tar.xz",
+    "hash": "sha256-H/GvKtKsONxYX8ZoKG2HU0zNIFN83OsBDx5JuC9vAyc="
   },
   "kgeography": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kgeography-26.04.1.tar.xz",
-    "hash": "sha256-xogOquZ80AfWAmwQbOSWksGvu4nEMz5jdHzqmhm4yvk="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kgeography-26.04.2.tar.xz",
+    "hash": "sha256-O9J/5Xfs5w3GPJQsVjXANcANd0MjbCWeSryS48Kajow="
   },
   "kget": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kget-26.04.1.tar.xz",
-    "hash": "sha256-orWmrJ6te+6jIYOx+d23TvWSBLDa8feP9Qt9w/nk420="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kget-26.04.2.tar.xz",
+    "hash": "sha256-5GQyFN3DxD6to0XuszQYljyfiAkDoEENsjIEI1Ib5mk="
   },
   "kgoldrunner": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kgoldrunner-26.04.1.tar.xz",
-    "hash": "sha256-tNbPdFx5eQDso7ePL/OrsLdDJH+3IwvIZwToeM2f/LQ="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kgoldrunner-26.04.2.tar.xz",
+    "hash": "sha256-4bLw5rBsnOrXKY3N28sX4OUNR0AEcG5EfbjgFE93SNQ="
   },
   "kgpg": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kgpg-26.04.1.tar.xz",
-    "hash": "sha256-tNrzW58+gyKLzkwHdTE7JhfOgb1Wncf0czeIZxKAaAQ="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kgpg-26.04.2.tar.xz",
+    "hash": "sha256-zXTzM5v+AZCPwpfYdwv6rnRgLdxaMbcLcN7b2DHZu78="
   },
   "kgraphviewer": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kgraphviewer-26.04.1.tar.xz",
-    "hash": "sha256-f5v8DCULKHq97r6PYKPlfNR34TFUETvezmF4Gz3bGoA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kgraphviewer-26.04.2.tar.xz",
+    "hash": "sha256-r64vDkvv3oElxVtSvmkInrsCtaH9YAdax1NsO/DQHH4="
   },
   "khangman": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/khangman-26.04.1.tar.xz",
-    "hash": "sha256-mWGOoJ77CB8jC9UQryKq3hd0YjvyFm1pZjs7EcGqV0c="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/khangman-26.04.2.tar.xz",
+    "hash": "sha256-kt9EoX9MsM1ir57MFvYWabg/HCWfcJktMfw8dnOdB4w="
   },
   "khealthcertificate": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/khealthcertificate-26.04.1.tar.xz",
-    "hash": "sha256-jSs775DnjTWpkBlGbPyIVtF3WIGSWig2svue+yl7M8E="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/khealthcertificate-26.04.2.tar.xz",
+    "hash": "sha256-YGHI7vRg/3VVofFeacXAPgCauQcGmhg76WCxgH9VdsM="
   },
   "khelpcenter": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/khelpcenter-26.04.1.tar.xz",
-    "hash": "sha256-Zc04vfA6N5crO1gg2hJaMBUFIAKZdw/J3FvFcUMpWxc="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/khelpcenter-26.04.2.tar.xz",
+    "hash": "sha256-4/lbbI6qbX40eWUqdi3tdzhK+HR5YXMbQU+sNBTVl5k="
   },
   "kidentitymanagement": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kidentitymanagement-26.04.1.tar.xz",
-    "hash": "sha256-TpOjWiuzTkfJ0n+QxwNl046tELM0JJlGIlq7kcv+VZA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kidentitymanagement-26.04.2.tar.xz",
+    "hash": "sha256-9dELwuIIY4ksCnjnB3kKVpHP3C3+feuqp0m/zi5L9/8="
   },
   "kig": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kig-26.04.1.tar.xz",
-    "hash": "sha256-CFDlSI/3xxIP7UdWgeynzA0LkNiGlSP07IjjcOUUlDY="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kig-26.04.2.tar.xz",
+    "hash": "sha256-CD1n7lWWvK0p81p8pZwHJhBQTPia/aYYwb26kifUNVs="
   },
   "kigo": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kigo-26.04.1.tar.xz",
-    "hash": "sha256-3GoGd1Z1PaXm+2wFH4eiq9gGzQSlNLGshSw4VKXZ7Xc="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kigo-26.04.2.tar.xz",
+    "hash": "sha256-4niD0dwIV4ougNI0LshHgQBmv22W3gukosb7BMmrQMY="
   },
   "killbots": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/killbots-26.04.1.tar.xz",
-    "hash": "sha256-7OXAsKhO5PCEfshF1o/z8EZqki9BVDCzedsyPV+9wL4="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/killbots-26.04.2.tar.xz",
+    "hash": "sha256-9GnmuP7xvkSCD6fO6EOdfLG0iQmpUhZWph7XYGJdeBY="
   },
   "kimagemapeditor": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kimagemapeditor-26.04.1.tar.xz",
-    "hash": "sha256-hh0jNxDjM7hjEAFqLV4Gvcd+Q1h02qAincMiMAmGOtg="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kimagemapeditor-26.04.2.tar.xz",
+    "hash": "sha256-XptLqnjAeZz4EGlTMq4HQN7qzAxVwYgJEL+UUSYHVn4="
   },
   "kimap": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kimap-26.04.1.tar.xz",
-    "hash": "sha256-N7xMk0s/G9SMZhxwoRoccsjPWoWaeGBWbu7aeJ2Qdag="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kimap-26.04.2.tar.xz",
+    "hash": "sha256-DNuMAYafgokTdfXHWH8C74p1HmgDGu2U49C0fzAfyag="
   },
   "kio-admin": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kio-admin-26.04.1.tar.xz",
-    "hash": "sha256-AzLlPnvrzqT3bYhHiq1NUacrojwyGEzOiOThvPfU5/g="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kio-admin-26.04.2.tar.xz",
+    "hash": "sha256-2OUmDClJDgffBMF3LtF4Lfwl09wmUKz9j44ExTanwDY="
   },
   "kio-extras": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kio-extras-26.04.1.tar.xz",
-    "hash": "sha256-9Tpk++Xwu8rd5V80f+9B0vOcC1zct8dN+N7nQ57hGUw="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kio-extras-26.04.2.tar.xz",
+    "hash": "sha256-r0lBr2JPiDiR0zcBqgzkIW1t4RTbPkolAJnFLT1CrKo="
   },
   "kio-gdrive": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kio-gdrive-26.04.1.tar.xz",
-    "hash": "sha256-U6T+5ePg9NrZr60LI22i0i8a+Cx3zIylyQMM0RNoTUU="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kio-gdrive-26.04.2.tar.xz",
+    "hash": "sha256-af+43nK5fe7EmGdW1qLO5Qs/3AOFqIpys5J7utGKPjw="
   },
   "kio-zeroconf": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kio-zeroconf-26.04.1.tar.xz",
-    "hash": "sha256-H5OmrFj/vYnB33pdVo/4BT5T4OnPQdNitmJNH77XCjc="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kio-zeroconf-26.04.2.tar.xz",
+    "hash": "sha256-kwh3ZOF3MTnjKrHdXoppthVDF/NNK8NxNF0uZ1d2nVY="
   },
   "kirigami-gallery": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kirigami-gallery-26.04.1.tar.xz",
-    "hash": "sha256-XDMRi4vxhU5LYiNSoj3brvINCSrVU7gAW117CrAgDcs="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kirigami-gallery-26.04.2.tar.xz",
+    "hash": "sha256-cu86RlndTO5VcqYloBTmwqi0Bs6luzQkomOq/8L8u60="
   },
   "kiriki": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kiriki-26.04.1.tar.xz",
-    "hash": "sha256-50fVB/2+yma9ekoZyqgQYyGAOWDjz0rUpLZ0GMrSbZw="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kiriki-26.04.2.tar.xz",
+    "hash": "sha256-DMQUd1so2mF2ZfqQTZUMLZJmfd+U1MTa5cWjAllrvd0="
   },
   "kiten": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kiten-26.04.1.tar.xz",
-    "hash": "sha256-gtRWXxrZ1PAVDoZmPOfCvOKiyFTaMSndcCMFvbTjJLA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kiten-26.04.2.tar.xz",
+    "hash": "sha256-oE5quZzHjlmzjwgtT0QR6uPNEDlaeaK9EigF+P2Dr6A="
   },
   "kitinerary": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kitinerary-26.04.1.tar.xz",
-    "hash": "sha256-XRrcZt6BPTaXMO4gvIvsg6+E5BB1rqcfIvogAke3Uq0="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kitinerary-26.04.2.tar.xz",
+    "hash": "sha256-hu6pg8lp+h/tK9wipG+ADAK2bFEgh9pvAHIyTSjm1cY="
   },
   "kjournald": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kjournald-26.04.1.tar.xz",
-    "hash": "sha256-QT2sGLNIlut0uz0+FmR78HoMlGH5f76DLBq+tfH2h6A="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kjournald-26.04.2.tar.xz",
+    "hash": "sha256-aUe5HAvANonQWAOTPPXowmqoxd3qH8pOnwFsNmimTbc="
   },
   "kjumpingcube": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kjumpingcube-26.04.1.tar.xz",
-    "hash": "sha256-TZw7FKPvbNG5gzFDX3B7pvb1mYIswpk3jCAmuPBCCWQ="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kjumpingcube-26.04.2.tar.xz",
+    "hash": "sha256-EEjQ02MiWRUTtiEZG/CeLP962rsIvWal3HpV4LetV3U="
   },
   "kldap": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kldap-26.04.1.tar.xz",
-    "hash": "sha256-SmPOYsuxLZwN/HUC8fg895KW4u5nhbooPnhyxSfD3Fk="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kldap-26.04.2.tar.xz",
+    "hash": "sha256-WYij4WDufF5O3/1EIiWkaFpVu+jYGnsSwpD7mAiZEg8="
   },
   "kleopatra": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kleopatra-26.04.1.tar.xz",
-    "hash": "sha256-O/H/HpqswLjI0RJyEAthlb9+RNe9PpitzekDUsRpVF0="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kleopatra-26.04.2.tar.xz",
+    "hash": "sha256-yvrseXXvKNVX/h8oDCxivq6G9MZCz5adfLycBeD/eu4="
   },
   "klettres": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/klettres-26.04.1.tar.xz",
-    "hash": "sha256-KUOzRcD4+LY0pq+fWOvsEeqI/88tvJiQgFBSg+HoSgE="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/klettres-26.04.2.tar.xz",
+    "hash": "sha256-T2tnWBGcKGmUnRKIybNEvJfyffp0F5xacWeGCWKzrAI="
   },
   "klickety": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/klickety-26.04.1.tar.xz",
-    "hash": "sha256-QWF8EXm1eZXEdgsMp9jhrMw4tQLttjzvSqQ+lYHtwjA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/klickety-26.04.2.tar.xz",
+    "hash": "sha256-m3ESV2o64riEdk4r9qXgNlM6Bk+l/B2sKlm9UHMp9Os="
   },
   "klines": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/klines-26.04.1.tar.xz",
-    "hash": "sha256-ZVMZkqEeCFMWofHcHWEpkSLkszXHI4u99wG04gl6cKQ="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/klines-26.04.2.tar.xz",
+    "hash": "sha256-puHneLLrihAIbD1SHS/tvkiOykk1TrQEJ4qIWTT9dq8="
   },
   "kmag": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kmag-26.04.1.tar.xz",
-    "hash": "sha256-vANa3dmUItPkZ62zZzZXe1rsLYrVx8BDZH+PjLm6Xm8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kmag-26.04.2.tar.xz",
+    "hash": "sha256-yJxe7oRLfUcdR33+5VP8ItcoQ/i0xFLZ4yLM4qutzf0="
   },
   "kmahjongg": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kmahjongg-26.04.1.tar.xz",
-    "hash": "sha256-Z0Q4iwPEu+zn93UUtOlq//6zG67hOFEyxzzb9IC3dCY="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kmahjongg-26.04.2.tar.xz",
+    "hash": "sha256-1sBj2iP15bbzS4Hgw73FKkMPczK+z/pOsapR5Y6HQNo="
   },
   "kmail": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kmail-26.04.1.tar.xz",
-    "hash": "sha256-pbjD/RjY8DEsXRSrbE1aS22ENmm3tGMdhOv3QHC2ohc="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kmail-26.04.2.tar.xz",
+    "hash": "sha256-jJGF1jTu6z8VESZDn9An9UqfEkqOhl+9prEQmTvTAPk="
   },
   "kmail-account-wizard": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kmail-account-wizard-26.04.1.tar.xz",
-    "hash": "sha256-UItZlL3Aj8QkIyw4VXOviWJlXVq9RHEr0/KTRepg2lM="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kmail-account-wizard-26.04.2.tar.xz",
+    "hash": "sha256-WO+vOrVG0IJPBdOXJyVTVH38R7gYTvWZdtfTViD31l0="
   },
   "kmailtransport": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kmailtransport-26.04.1.tar.xz",
-    "hash": "sha256-yQb1QlL6gAXz8agPsdgbmLCoN2MTSP/XfRJTENAHn0Q="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kmailtransport-26.04.2.tar.xz",
+    "hash": "sha256-uKdPOkuU8ieOVwwpEH6AWZ5Io0w9ubxweAvtw+PyTns="
   },
   "kmbox": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kmbox-26.04.1.tar.xz",
-    "hash": "sha256-P0XGd4WeFewWvkxxCBECKTFinMzymZkoLs9jWDIzvMw="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kmbox-26.04.2.tar.xz",
+    "hash": "sha256-J+eWYQt+eiJJtGc/2KJ7WcktWm/hqa+eNezWMIzejxU="
   },
   "kmime": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kmime-26.04.1.tar.xz",
-    "hash": "sha256-eWFqe8KHEPjy/E5+7lM0LoPFiWnu8JunDmPuIBdHLmo="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kmime-26.04.2.tar.xz",
+    "hash": "sha256-dHNSL0LYRoTNcf51Scxmih/P2RcWpyhg3JvLqoVp7W0="
   },
   "kmines": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kmines-26.04.1.tar.xz",
-    "hash": "sha256-z0qYJjI2IK5gmYwkJbVVo7TY/YtOFgW7rrCrPZn6zWo="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kmines-26.04.2.tar.xz",
+    "hash": "sha256-wBEcDgVePoiFO+gO5tP2JNOjodfv4EgQKAYy4C4P0DA="
   },
   "kmix": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kmix-26.04.1.tar.xz",
-    "hash": "sha256-au93NbaauLg1lbazaaZNuO5C3BFlREQTKRui8yQ9LOs="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kmix-26.04.2.tar.xz",
+    "hash": "sha256-Xx0COY7IE8NQWng6KP9O7PW4BQrPvmzDtBQF/Y0/4WA="
   },
   "kmousetool": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kmousetool-26.04.1.tar.xz",
-    "hash": "sha256-A64ITZLqStprhfcjves5bL9QJ1EhG9ZF+GHfY+93fy4="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kmousetool-26.04.2.tar.xz",
+    "hash": "sha256-fxKPJcBT5nfIqMaecyML5dQE/XxzLXFf97LrCDWTw4U="
   },
   "kmouth": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kmouth-26.04.1.tar.xz",
-    "hash": "sha256-SOmnoAMLBY2+80wU7LRNDD4IxZcou41UmIKhjanKKjk="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kmouth-26.04.2.tar.xz",
+    "hash": "sha256-+xlK7VM3xApbuQkmZvZWcx0OK4a5Ku/zOhBg+crHfBE="
   },
   "kmplot": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kmplot-26.04.1.tar.xz",
-    "hash": "sha256-etFBYaDeA7UsMixFX/AS9B5vRGUAarkOVE1PGzoyK9E="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kmplot-26.04.2.tar.xz",
+    "hash": "sha256-oJ+spcQoUii/NjlGkfywVCIaN3bCm4ERUBTw80rNJxs="
   },
   "knavalbattle": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/knavalbattle-26.04.1.tar.xz",
-    "hash": "sha256-fdvHDVhsmFzzhfm+sYB7YLu9cwWJsXbO1Ah6FV6fRGs="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/knavalbattle-26.04.2.tar.xz",
+    "hash": "sha256-87BzM/ED5jju53lRbv5M2jiGn7DdVUUI16Cy6WB42ik="
   },
   "knetwalk": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/knetwalk-26.04.1.tar.xz",
-    "hash": "sha256-vFyVMFyGT2wF4jVBr4n7Qc2ncydMr41DPtZM0zeTE9k="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/knetwalk-26.04.2.tar.xz",
+    "hash": "sha256-QiKPnUCwNG17QohTDAyFnfgX5kMWaNX8kG51OeMaXrY="
   },
   "knights": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/knights-26.04.1.tar.xz",
-    "hash": "sha256-QbqJamEEWoJGv9vIofJrMwqWozDQdoagQ2DLd8afQz8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/knights-26.04.2.tar.xz",
+    "hash": "sha256-EuRoOUzgZsRz20R15BdmXkpSrg0ZmV/7LINZQX9jWAE="
   },
   "koko": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/koko-26.04.1.tar.xz",
-    "hash": "sha256-cIEBSOL4YyUBfqbGRG0X37lg/Yzma12fnsDnuNFC2VQ="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/koko-26.04.2.tar.xz",
+    "hash": "sha256-IMl/gRVUhFWujyFVcLRFJ5+kIHF1alCbTG3CfkHUgjo="
   },
   "kolf": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kolf-26.04.1.tar.xz",
-    "hash": "sha256-eHJg6AXt3SGO5oaLZrPIyjYVpdGL+Sf5uAp6Z6BaFI8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kolf-26.04.2.tar.xz",
+    "hash": "sha256-PHJ2tCysw0b/4FuqELllGWj+q11y4me0X7WYipo6GUE="
   },
   "kollision": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kollision-26.04.1.tar.xz",
-    "hash": "sha256-59cAXTbumFqLjJAF1KSaGgOS6SlEumWqfQ5HKN4bNU4="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kollision-26.04.2.tar.xz",
+    "hash": "sha256-JiG7t9NL7p3D1szRvJDjFe7V4ut+5zy2Y1uDtLLqkyc="
   },
   "kolourpaint": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kolourpaint-26.04.1.tar.xz",
-    "hash": "sha256-IiXRlLKvdJjECixoQmuMKN/Avrg9xbk96T5Qs+TXZgk="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kolourpaint-26.04.2.tar.xz",
+    "hash": "sha256-m2XGNuMOCjdjUsZrtw3nT64rcyydJFMfzBe+hj8nEms="
   },
   "kompare": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kompare-26.04.1.tar.xz",
-    "hash": "sha256-3HX3W1LK2UFdXA+oPaX1P76imFWfStjapAT6lxbOfz0="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kompare-26.04.2.tar.xz",
+    "hash": "sha256-cTDuSS2msS8LM+cFtwUUzV6xEBm1eZyWN2+ZXKBS+jc="
   },
   "kongress": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kongress-26.04.1.tar.xz",
-    "hash": "sha256-NBNBUUoCsxX/kFkLjrlWntz8HxyKKcZKMbhrt6UXHjc="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kongress-26.04.2.tar.xz",
+    "hash": "sha256-9MP1uQ4oZHuEFZ6RkAyv4/+DL89hi/2hodUvS4uRN0U="
   },
   "konqueror": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/konqueror-26.04.1.tar.xz",
-    "hash": "sha256-AElyYFjjI9Rv0eticbMMrmKJ2Ci6pFCNtgqwsvR3pPk="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/konqueror-26.04.2.tar.xz",
+    "hash": "sha256-qpo1+B+h8wqsHXe5AI0HT7BBsqfBIxnR+MmxlBN+V94="
   },
   "konquest": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/konquest-26.04.1.tar.xz",
-    "hash": "sha256-ubaDwXfh0NoeyWYoGACXCtoe+4TMPX00Bcul2I+hyKo="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/konquest-26.04.2.tar.xz",
+    "hash": "sha256-1QCfsH4ZVduIAbe6v1ItH4NVHmxf9DQ251CLa1Xx9VY="
   },
   "konsole": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/konsole-26.04.1.tar.xz",
-    "hash": "sha256-TFnavEtkIBxhRY6Jl6ZtGqfcmLGB5ehfPA9ctpBm2WM="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/konsole-26.04.2.tar.xz",
+    "hash": "sha256-2BppbWoxbQyPq+POzYN4P2Vu6XxwztiVE7P9FunSFqw="
   },
   "kontact": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kontact-26.04.1.tar.xz",
-    "hash": "sha256-8TfdyE37J1liH31tY8pgh59A9sL/rj0gbi6A8um9R0M="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kontact-26.04.2.tar.xz",
+    "hash": "sha256-fvWohJ98IfPCFGRmssbs204gptKMEffn8XDci/B+9Cg="
   },
   "kontactinterface": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kontactinterface-26.04.1.tar.xz",
-    "hash": "sha256-rsyHGAlnbWpw+WOoDot18x5Sf2Uz5rWmucQJsp0KGrU="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kontactinterface-26.04.2.tar.xz",
+    "hash": "sha256-wZABZw3qNvYYL2XnzdXWHFf4itOsWumUFgI9DRUef/g="
   },
   "kontrast": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kontrast-26.04.1.tar.xz",
-    "hash": "sha256-CwASn/GpHHGZ3Q/aL4f4HZyhDcwKUtLZH9x/bGp114k="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kontrast-26.04.2.tar.xz",
+    "hash": "sha256-PVXs3v9jUFkHEsQmmbKkY6lmZsq+6xTvYGVNphCPxqg="
   },
   "konversation": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/konversation-26.04.1.tar.xz",
-    "hash": "sha256-wXF9vsX5POI45sNIhXMMc2S3lRFNfa37OsGshQbC74k="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/konversation-26.04.2.tar.xz",
+    "hash": "sha256-/J7FxpfgBD6oaGgGjfd9e2xgqo7MlmTbOHO4UnDxofU="
   },
   "kopeninghours": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kopeninghours-26.04.1.tar.xz",
-    "hash": "sha256-s8TIdx06QbROBqw1FqW0lgErgLiQ5i/GalOkYFDEi4c="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kopeninghours-26.04.2.tar.xz",
+    "hash": "sha256-AAGUYZAQXaBCEh2TvwEC1VTdShG9ybRHcYZAaY/MY/I="
   },
   "korganizer": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/korganizer-26.04.1.tar.xz",
-    "hash": "sha256-G5Lo7ebummwEYDLaddAIc9JYSw2ydDMeBkQUNA/J2ts="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/korganizer-26.04.2.tar.xz",
+    "hash": "sha256-eLhWFU8IMFo4Fyw7RR/E7y8YUrICsQnyrfnz6Xr2daI="
   },
   "kosmindoormap": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kosmindoormap-26.04.1.tar.xz",
-    "hash": "sha256-dxFONJVqWkKEFGol4L+6O/QsENCd5O8HPqBGjyY/l2U="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kosmindoormap-26.04.2.tar.xz",
+    "hash": "sha256-QYFD2SEptEITvm/khGp1urlM++ubpjZ2Z7KiBX0X8uY="
   },
   "kpat": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kpat-26.04.1.tar.xz",
-    "hash": "sha256-NalRI8yYVjlw+FSnOs8GPBOWcPWSvQB22ZcjDEyGsno="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kpat-26.04.2.tar.xz",
+    "hash": "sha256-wK4Q8sEOJBM1HqecvIPZpW7Bw3xXBl3D1eSB03x2r9c="
   },
   "kpimtextedit": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kpimtextedit-26.04.1.tar.xz",
-    "hash": "sha256-JnDMYQOcgrPhnsNmhs+nOsgfGa4Y9M+IWgrOSz34BYI="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kpimtextedit-26.04.2.tar.xz",
+    "hash": "sha256-2TfE5bwru+y4b5sx6G1a+xR4OoiwlmQPdKsTimnzDk4="
   },
   "kpkpass": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kpkpass-26.04.1.tar.xz",
-    "hash": "sha256-EIDQ/Trqx7GTmBgeDhLwbPQg8Ul+gOW7BV8kBIqCfrE="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kpkpass-26.04.2.tar.xz",
+    "hash": "sha256-deXWpZHTXttW/1oDeT1QvnxieQss/MuI1y7MaHQjI9A="
   },
   "kpmcore": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kpmcore-26.04.1.tar.xz",
-    "hash": "sha256-0Us0nxa9u8JghuXu6nHi/n1lcVf6ByHvOVLqQ57pb5s="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kpmcore-26.04.2.tar.xz",
+    "hash": "sha256-OK2cG1IRWFjNeP52NV2Bu024StLDGwkzvPWPTIW1ECM="
   },
   "kpublictransport": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kpublictransport-26.04.1.tar.xz",
-    "hash": "sha256-5JHJ5qqF5mJBLGLqNolfc77TNgBjN2Hb6PrBRQDnd/8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kpublictransport-26.04.2.tar.xz",
+    "hash": "sha256-lmn9wnEGf4KFHPeAT8YvwKWyKNSI+ekhejtl0Og5xrI="
   },
   "kqtquickcharts": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kqtquickcharts-26.04.1.tar.xz",
-    "hash": "sha256-FM3XW40La419Q1tsGjbwSQMOinTII0Aqsg9mHgg9kTQ="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kqtquickcharts-26.04.2.tar.xz",
+    "hash": "sha256-wpGQQWwyFeIS2TnnvVWbPLL+MXDtzzdL0bqhvd/6cF8="
   },
   "krdc": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/krdc-26.04.1.tar.xz",
-    "hash": "sha256-ISssKqpxwdKfQ1auZHhczKYApWXP4OAzSa/LldFESpg="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/krdc-26.04.2.tar.xz",
+    "hash": "sha256-Ic6ht4l4sBcpDp33GCMUnaU06X9vlkyp1i3nZ/oeAfM="
   },
   "krecorder": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/krecorder-26.04.1.tar.xz",
-    "hash": "sha256-xlYGGZd/8A3f92hLt7cMdDqgFeiLO039dSMUrujKLs4="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/krecorder-26.04.2.tar.xz",
+    "hash": "sha256-+PFvq8Cc6tgj1wesdvU5EfnOSEelGAkxIC61qWsvkhg="
   },
   "kreversi": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kreversi-26.04.1.tar.xz",
-    "hash": "sha256-/1Ysm+bchWvAdy7wsQ9Zc4IYQnWcTO9zgP9rgYM2ygw="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kreversi-26.04.2.tar.xz",
+    "hash": "sha256-70QOmLJek9zWvtj4cCYMPUynDFMupnYkBTz9UySMnOE="
   },
   "krfb": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/krfb-26.04.1.tar.xz",
-    "hash": "sha256-WRkmogOkFUa/SSOfxGT3MLetGko6WuSSBGFtK2Ne0f4="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/krfb-26.04.2.tar.xz",
+    "hash": "sha256-9xxqmV+24bBwhLuHcPfb0S2nbC8/6NfZ+R1wJO8ZnVw="
   },
   "kruler": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kruler-26.04.1.tar.xz",
-    "hash": "sha256-3PmqrzSZUL0vgzllPFDAUWbadKGbuS3o8qjk4n6y6/s="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kruler-26.04.2.tar.xz",
+    "hash": "sha256-Wka7DFJN2P4J5bwvkLb6giCDS/rXYSxyZe8M9BPxmss="
   },
   "ksanecore": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/ksanecore-26.04.1.tar.xz",
-    "hash": "sha256-cq24lSE/rs0ngtfNLVEl8s2O9AXm9GU/PXBqSRWSBeI="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/ksanecore-26.04.2.tar.xz",
+    "hash": "sha256-j4Sgj5hAVc7XoaIFG5ogRNFcCpUjEhpWrKZr/lqyadk="
   },
   "kshisen": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kshisen-26.04.1.tar.xz",
-    "hash": "sha256-mq01VKXaElnf20S0BLSQ+6QPR6eeNMx0JVI+8pdbnds="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kshisen-26.04.2.tar.xz",
+    "hash": "sha256-ZN7ktjBYremruKVTccmfOPiMBIw9wMA2dPeuAF1T4UE="
   },
   "ksirk": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/ksirk-26.04.1.tar.xz",
-    "hash": "sha256-Oo18AuL17837DKzT8CfcScr5esinEDhSEQ2fzyC50HM="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/ksirk-26.04.2.tar.xz",
+    "hash": "sha256-Csh3LK82NHFtGqaLP24P4/5kOW9Lo+qpx/UgOo2kAVA="
   },
   "ksmtp": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/ksmtp-26.04.1.tar.xz",
-    "hash": "sha256-gb8eGXV2cbG2nLd5C0Iv5IFL+xP6xyZAWSAbAyRUwfE="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/ksmtp-26.04.2.tar.xz",
+    "hash": "sha256-L6yssgCViNoig2ldmjUQSNR4kgrrkYjJMhZJhfx+9oY="
   },
   "ksnakeduel": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/ksnakeduel-26.04.1.tar.xz",
-    "hash": "sha256-i+Vqqnp1Zyhq524G05JZ4098SEewvI51pyMSjwzeu/E="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/ksnakeduel-26.04.2.tar.xz",
+    "hash": "sha256-H73tTiD6QnlPumzzcw176Z5F4pwP0YX4ev7h7m4ffOE="
   },
   "kspaceduel": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kspaceduel-26.04.1.tar.xz",
-    "hash": "sha256-GenM6sNLof1ELA17ggi01DBUEFKHBA5xJ4g2uXTXn1k="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kspaceduel-26.04.2.tar.xz",
+    "hash": "sha256-uGnKNs5xO8V3g3a4v7iX0XOVGw6Oa56fQPjHPJtZKjQ="
   },
   "ksquares": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/ksquares-26.04.1.tar.xz",
-    "hash": "sha256-yrhQEDS6hMeCeYdoBx4HDIYyCcZKqhjNNSi6nJXFwgU="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/ksquares-26.04.2.tar.xz",
+    "hash": "sha256-Q2VINRUT2wOcd+MPri90bnALKt/fa851/Dbp7RdPJtM="
   },
   "ksudoku": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/ksudoku-26.04.1.tar.xz",
-    "hash": "sha256-Xj8vr4blndeCWaw387dFGz/M1W21vMIxXIWgh8YsWkI="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/ksudoku-26.04.2.tar.xz",
+    "hash": "sha256-jbT5AcCs6PIZOP3xSaaeE/6049sxLMcCEsupXzRIddE="
   },
   "ksystemlog": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/ksystemlog-26.04.1.tar.xz",
-    "hash": "sha256-dND0zY7SiaCbvTJhNf8LIMIE3ZSPIp4yMbE30A1aXI4="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/ksystemlog-26.04.2.tar.xz",
+    "hash": "sha256-AIFbUxi5FrpzPW6DBbZhi/5Mn7NzYUDfjuAk2sSFAJ8="
   },
   "kteatime": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kteatime-26.04.1.tar.xz",
-    "hash": "sha256-pLgmTjREL2oj8+Vh7/iNkxyC/Jeud20umAQB0+LaPek="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kteatime-26.04.2.tar.xz",
+    "hash": "sha256-38557HG4nvc/rZCYcLBKnzO1MLR2enPf8EEyYE3nHvc="
   },
   "ktimer": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/ktimer-26.04.1.tar.xz",
-    "hash": "sha256-tf9SAxSGWZ5eWrsqj8VCEhVjpZQvPOu80DQL5NQuK5w="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/ktimer-26.04.2.tar.xz",
+    "hash": "sha256-q0Gl4W6C16kmGHu4AtOtdU43EgeRyKaVez5FWhgrN4k="
   },
   "ktnef": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/ktnef-26.04.1.tar.xz",
-    "hash": "sha256-G1vWHFSeowZzD/b30t5D4HOLDRgKC2MUgzm330AiWys="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/ktnef-26.04.2.tar.xz",
+    "hash": "sha256-D7g48SXH6VLJXrTspaDdg7Urn8n1yRR231bDfgSx7lY="
   },
   "ktorrent": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/ktorrent-26.04.1.tar.xz",
-    "hash": "sha256-0Whim4DHhqWn2cKEA5hExeLLcIbY/ZqjeoH2RUbsaIM="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/ktorrent-26.04.2.tar.xz",
+    "hash": "sha256-vfXdz6uM2VLXcsWs2AGZLbDjM/GWd8joA7+oygamGRI="
   },
   "ktouch": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/ktouch-26.04.1.tar.xz",
-    "hash": "sha256-/pP7oY9MHAGgGaDEYu6JBGKpLaQCwqE4UooI6dHdokE="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/ktouch-26.04.2.tar.xz",
+    "hash": "sha256-/eRGO5Yj/xG0kmzjHUJxe6mX0UwLkCrmUGCmPWLCs6s="
   },
   "ktrip": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/ktrip-26.04.1.tar.xz",
-    "hash": "sha256-gKUUaMCcIbEcCD1Dr7aVZVxZugxOvZlvSDMLDLryckw="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/ktrip-26.04.2.tar.xz",
+    "hash": "sha256-SkDJjjRU3mkiR/GB3yTC460hbECP8iHIb2B1uxrw7KA="
   },
   "ktuberling": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/ktuberling-26.04.1.tar.xz",
-    "hash": "sha256-cEEweSP1LiSb7vlhmeEFtiON5568fvcj5qMF7VCaA/Y="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/ktuberling-26.04.2.tar.xz",
+    "hash": "sha256-8K12IFCtX170At7PkvTNuPKSX5Rlac9ZNqPKaLJ54iw="
   },
   "kturtle": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kturtle-26.04.1.tar.xz",
-    "hash": "sha256-b9W8Eehy6g3qpZzrdiv1UPMbOW5JtRXCMSMMDxPnEYM="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kturtle-26.04.2.tar.xz",
+    "hash": "sha256-QuMGli9Hlduoky4Axd/HDceJK2d5rZfhrJUIFsRMAjM="
   },
   "kubrick": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kubrick-26.04.1.tar.xz",
-    "hash": "sha256-M1HSDvDrATW9EQYFx6xbL04ItUbWr4kuyCdUvE8iKwU="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kubrick-26.04.2.tar.xz",
+    "hash": "sha256-g3P3nutbYV5DhQ0DbVomzZ6XDNMllbul5iotPpZIkjA="
   },
   "kunifiedpush": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kunifiedpush-26.04.1.tar.xz",
-    "hash": "sha256-S+f5NDvCM2SEhH/0byzdJuyGmoUf0AcqTQuTPYiHCM8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kunifiedpush-26.04.2.tar.xz",
+    "hash": "sha256-FbbHxGOVOw07Cujf3enepBrn6sd9A2ypXbb4fRqKj+E="
   },
   "kwalletmanager": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kwalletmanager-26.04.1.tar.xz",
-    "hash": "sha256-f+ByTWTvzBfJemEfa9HqWc0TqrWWmstTzb7tdtZR508="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kwalletmanager-26.04.2.tar.xz",
+    "hash": "sha256-lpMljfVrwI3A/BIs4263nuBEmNO+dwZjWvE088nr5eo="
   },
   "kwave": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kwave-26.04.1.tar.xz",
-    "hash": "sha256-6pMHuP1HCxE7XEAAu3en/U0Zj9cav1FaQKcVQ7KOZmw="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kwave-26.04.2.tar.xz",
+    "hash": "sha256-r1ZdQPQJ9OCSpM9OcWneeShCFkFob9eObtLZNJHew+0="
   },
   "kweather": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kweather-26.04.1.tar.xz",
-    "hash": "sha256-xSJ8xm7FMJO8NW8h6lc5LpRiWP2xUnzunDEQZklvU4k="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kweather-26.04.2.tar.xz",
+    "hash": "sha256-hA4M8ndOEhh6rOhzWQO3MzVbvsqdnGX6nrU/eVxLXRg="
   },
   "kweathercore": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kweathercore-26.04.1.tar.xz",
-    "hash": "sha256-/DrIwMXwrloqQ/lYfX6BHVPU/6+6HePuAqtVEFoKU2w="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kweathercore-26.04.2.tar.xz",
+    "hash": "sha256-03C0WBmDWXsWo4P8ZyBhGMj2pn8PXWQh6X3Wt2laYNk="
   },
   "kwordquiz": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/kwordquiz-26.04.1.tar.xz",
-    "hash": "sha256-4OgCp4rF9BDTwWzc1PL9284mtAxuK5UlqjJKHnqkXck="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/kwordquiz-26.04.2.tar.xz",
+    "hash": "sha256-S9nqngXwCsKydkVzNa7l1Iwyt3VY5PgCxkMwVgR/Vd0="
   },
   "libgravatar": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/libgravatar-26.04.1.tar.xz",
-    "hash": "sha256-CeRoMHRI6Nd7DZTObe/SouYazEdspvKUugXadsFtlcY="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/libgravatar-26.04.2.tar.xz",
+    "hash": "sha256-hL80vwWwgjU0uctAzviAOuLmVKnHql6CMpbtxKACvGw="
   },
   "libkcddb": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/libkcddb-26.04.1.tar.xz",
-    "hash": "sha256-+nO3ijbnRnv5n4jzTCuuho9fT3Ewb0vbwibXCtMHGUk="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/libkcddb-26.04.2.tar.xz",
+    "hash": "sha256-07jYO/VILMXtLVgwlglA+wOX/n/Pu6z4XIwraPdSo4s="
   },
   "libkdcraw": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/libkdcraw-26.04.1.tar.xz",
-    "hash": "sha256-3ImLdIj4TB4obUd3WgViQCyVRkfatiJxnZ+VPZC9mu8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/libkdcraw-26.04.2.tar.xz",
+    "hash": "sha256-DOtOOueSHiX/njxKwGkzIVIfqMRV0/RBUtA7P/u6OR0="
   },
   "libkdegames": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/libkdegames-26.04.1.tar.xz",
-    "hash": "sha256-Mcg7YYUet4eaS5bJYc3rMvThMat5gSLBjbWe1nPwrxQ="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/libkdegames-26.04.2.tar.xz",
+    "hash": "sha256-r0TUayijRJtvgF0DFt3ORnQpZxneBADz46U6jcWfGQU="
   },
   "libkdepim": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/libkdepim-26.04.1.tar.xz",
-    "hash": "sha256-BgpKg7RDushiVNS6wuNOCMJyehKnNDwBooxoSZPy4FI="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/libkdepim-26.04.2.tar.xz",
+    "hash": "sha256-mu1jF5UQ39hCSDAZWVon1E+XoOPAXo6hDEwH+eUy7v0="
   },
   "libkeduvocdocument": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/libkeduvocdocument-26.04.1.tar.xz",
-    "hash": "sha256-KZT6Gzxm3LINlpFH//7yj683XAc7Ka7aN9tfNDLCHik="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/libkeduvocdocument-26.04.2.tar.xz",
+    "hash": "sha256-2h+jP5GKF35gv1H6WJdI2P9C/CMKerDVVdDrigHAn/c="
   },
   "libkexiv2": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/libkexiv2-26.04.1.tar.xz",
-    "hash": "sha256-eCfHENtLY9BZoHIbaiqDNmPQxFe/QhnrjfwcmLGck+U="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/libkexiv2-26.04.2.tar.xz",
+    "hash": "sha256-/diyykczOSgWdrzNG+HWv33y92RIIsUqXLc6+FNahU4="
   },
   "libkgapi": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/libkgapi-26.04.1.tar.xz",
-    "hash": "sha256-9vRW9s2Q16XxvCx8SaWBMRnZYmPKOzN+bG5pO8YEAnA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/libkgapi-26.04.2.tar.xz",
+    "hash": "sha256-/1KquqOI6aV74lEMztsMUU7141wCwMwlYheh5Nh26/E="
   },
   "libkleo": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/libkleo-26.04.1.tar.xz",
-    "hash": "sha256-Y0b++QWY0hA07aq+MiHWq6Xi+8NY7rdX2EyXNX0sztw="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/libkleo-26.04.2.tar.xz",
+    "hash": "sha256-+i7jdJFBBQjbXrBbvS9le+CBJxuODnGDhJ6WVySaxJ8="
   },
   "libkmahjongg": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/libkmahjongg-26.04.1.tar.xz",
-    "hash": "sha256-Lo2c0asDjRaG1jl6ilh7alk7p15rqysAhO87DUmGLHg="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/libkmahjongg-26.04.2.tar.xz",
+    "hash": "sha256-cYn64KgMPKufNLyT8XMwNhg+qRtLGw2nSFIvZTktNns="
   },
   "libkomparediff2": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/libkomparediff2-26.04.1.tar.xz",
-    "hash": "sha256-PU3eVE+k5lM3ox7+ndrQvTVnFZ6n3+GJpXV6PDEvQa8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/libkomparediff2-26.04.2.tar.xz",
+    "hash": "sha256-Mf7RdY+A5WCFKtFbwk1ul3jBpZg+ovt+4AgXlaAXUBA="
   },
   "libksane": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/libksane-26.04.1.tar.xz",
-    "hash": "sha256-jXgzX3jzWHKvqzsgYkQjVRi3VN0qL81SjnFuoN8f7h0="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/libksane-26.04.2.tar.xz",
+    "hash": "sha256-kmbl4zOE2hzX3Ip/4jb/k46fB1vqmiBWCITvy3+xxjs="
   },
   "libksieve": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/libksieve-26.04.1.tar.xz",
-    "hash": "sha256-Y2Geqn3woquovyBuicn+qPoAD9QE+Acyq/0cdfyH7yU="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/libksieve-26.04.2.tar.xz",
+    "hash": "sha256-u4eK7P4mFXJxjyWUq2ym3aGIy7BnK0sbJphBGZtNFFI="
   },
   "libktorrent": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/libktorrent-26.04.1.tar.xz",
-    "hash": "sha256-KrYbPam/eEhFx7ktotbYjmQiodh8vWObu85UkYiiBJQ="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/libktorrent-26.04.2.tar.xz",
+    "hash": "sha256-pvW6wAgxgufg2aUDT/aLU4r7aw7oItZJgFk+ievBjjE="
   },
   "lokalize": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/lokalize-26.04.1.tar.xz",
-    "hash": "sha256-h+kDrxfSrr82gzradkt7Ep6pALWsB4yRaUnUjHxghZ4="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/lokalize-26.04.2.tar.xz",
+    "hash": "sha256-6yABo+Hvi1ItGnY6kILTM0weMPp4fe0Str6dB/gEKSo="
   },
   "lskat": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/lskat-26.04.1.tar.xz",
-    "hash": "sha256-TBx44lB+w0+U0a2xB1Rmp5LUiGzdFVQhN58juBbhhSE="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/lskat-26.04.2.tar.xz",
+    "hash": "sha256-WzQgJgHUayH1DxRF+lNyO7hfphTt8er7bO/HReXViKQ="
   },
   "mailcommon": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/mailcommon-26.04.1.tar.xz",
-    "hash": "sha256-+nwk9U8YXK08OiMTHyzxS9xN8uJCR77HXb0bmmpiWJo="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/mailcommon-26.04.2.tar.xz",
+    "hash": "sha256-tlF3667mRHodYM+5lOsqA+Ov1itgEFBM5F2ZQ5zMnMw="
   },
   "mailimporter": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/mailimporter-26.04.1.tar.xz",
-    "hash": "sha256-7lYKvOJ5Gi554N4YZdXcGTeJzh/fAhwsaRfjKFTREj0="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/mailimporter-26.04.2.tar.xz",
+    "hash": "sha256-S6McHpHukXqW3qVT3MOMKoRz53oX6c5UO+trDUIXv5M="
   },
   "marble": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/marble-26.04.1.tar.xz",
-    "hash": "sha256-F0vrugRUiTn4SidFU5lPEjGRfOQ3QF8PYgUN/XcE/xE="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/marble-26.04.2.tar.xz",
+    "hash": "sha256-ix9LH7pyLEKFIVBCeAO7KPgA5cIX2aKoVJsSJkbvLUQ="
   },
   "markdownpart": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/markdownpart-26.04.1.tar.xz",
-    "hash": "sha256-o1eZWcDMK3p7+LeF5uhZyj3oo7Efl82A8duAGfWBaf8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/markdownpart-26.04.2.tar.xz",
+    "hash": "sha256-CUxMl8XmDvnpHMtJqZJqXITMna/W2jO+yDPx3ZaV3ro="
   },
   "massif-visualizer": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/massif-visualizer-26.04.1.tar.xz",
-    "hash": "sha256-P1UNqghGgibfyOqypn+Pn56PJE/EFz4WEjQvCl5IR5g="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/massif-visualizer-26.04.2.tar.xz",
+    "hash": "sha256-qeR1UnmmbCUvIfsnxTzqx1e9Xs8bwOml/CX2XHIcevE="
   },
   "mbox-importer": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/mbox-importer-26.04.1.tar.xz",
-    "hash": "sha256-voP+mHXqEUcROPwFXqV6tQqN4tAvK3uUx5dEdqQ1oew="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/mbox-importer-26.04.2.tar.xz",
+    "hash": "sha256-ZKDgIfZbQpvYX3p8JIqrPGS6CYsLc3CJGaDGjBznmE8="
   },
   "merkuro": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/merkuro-26.04.1.tar.xz",
-    "hash": "sha256-YZ26eXx8gBN+1pj6+hEYrQGwD/VIaEDGtIlaVhOCJ0w="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/merkuro-26.04.2.tar.xz",
+    "hash": "sha256-tI49X6WeprRgZoC2sv+BYKBNvjIpy1LSZkmD+qPDRDs="
   },
   "messagelib": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/messagelib-26.04.1.tar.xz",
-    "hash": "sha256-OwCgYDKZUJf4TLG1bvuXePw1v5T71qTqL3mZ5cxmPGw="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/messagelib-26.04.2.tar.xz",
+    "hash": "sha256-q/e/CNm/gvrXiG4ph38eJrdiNFAmxmfeVrT3DmkWb4U="
   },
   "mimetreeparser": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/mimetreeparser-26.04.1.tar.xz",
-    "hash": "sha256-Wu7Jr5s9WJqUg1DTL4cksUKoyCrQxUZbTpNLYVn2ghk="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/mimetreeparser-26.04.2.tar.xz",
+    "hash": "sha256-8VtiaCYSVYiOPphtZ7jznw1XFE6H2ZtG6Pq+eMrTANw="
   },
   "minuet": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/minuet-26.04.1.tar.xz",
-    "hash": "sha256-3Ru+BSdsvbC5JSEoyWdna9XPAjY6iltzsy2keQnu6qI="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/minuet-26.04.2.tar.xz",
+    "hash": "sha256-2HDko210jWAyaNaquQ8uAAW+t0O408/XqTzNZeJoLe4="
   },
   "neochat": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/neochat-26.04.1.tar.xz",
-    "hash": "sha256-it79ngls3UC5zkYK+h/pKmFuG7002P/qngLbOqv/CHg="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/neochat-26.04.2.tar.xz",
+    "hash": "sha256-tzckswEh7X4tYfGCClhjmMhRB9Sfh2QbtfHEbAcBV4Y="
   },
   "okular": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/okular-26.04.1.tar.xz",
-    "hash": "sha256-PYeg2en+YkNakTGQoKft11vsagLOLtpAiQRq3P/Gu6Y="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/okular-26.04.2.tar.xz",
+    "hash": "sha256-1RzFvpb25JEYFgiwEVrzfSDuFbCAtuQsDADim54Fir4="
   },
   "palapeli": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/palapeli-26.04.1.tar.xz",
-    "hash": "sha256-GFTcv8A424+V7Jc2p2lVfhKzVCcpBn4Hkyl/HPgtDHQ="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/palapeli-26.04.2.tar.xz",
+    "hash": "sha256-TSmXUquVZR88uGUftl4cwiYJHlP+E6KL1lks/ABUoG4="
   },
   "parley": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/parley-26.04.1.tar.xz",
-    "hash": "sha256-LrDiHVrZfrAf5dwMfxMJdx+l2TtqhhX5/Zhul6fQw7I="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/parley-26.04.2.tar.xz",
+    "hash": "sha256-EgdpDKSq9cx/4pmxIXOj0u7rVYgmuBVE2lKARy/dAPw="
   },
   "partitionmanager": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/partitionmanager-26.04.1.tar.xz",
-    "hash": "sha256-Sw8v04g/a4+lYH7WINx7QiszuHgpwR5ll6hp6izVqnQ="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/partitionmanager-26.04.2.tar.xz",
+    "hash": "sha256-J+EPb5reOwjtqL4YB+HxRw1tsiGWQivgYiTJUcVZPLU="
   },
   "picmi": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/picmi-26.04.1.tar.xz",
-    "hash": "sha256-cj9vwPPqS/WfKVW0brJQYoZLflu5gk+ZWl9vxElb5lA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/picmi-26.04.2.tar.xz",
+    "hash": "sha256-OGtUL7e23yPhjOTIdrdZ8LdNOuZFJGneUOS2n4cntFU="
   },
   "pim-data-exporter": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/pim-data-exporter-26.04.1.tar.xz",
-    "hash": "sha256-0AB9Ef+zvAIDeavdNuTE4kGPnetRHDbbmJHccQpbVrY="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/pim-data-exporter-26.04.2.tar.xz",
+    "hash": "sha256-iWKMCASKSlEdG2CAUchRDvbr9+3Qh59yRb28m6eV9Zw="
   },
   "pim-sieve-editor": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/pim-sieve-editor-26.04.1.tar.xz",
-    "hash": "sha256-rNp3Su7kg478RQxuGeffA4x1YGgoaZ4Trb8oDO1GPEA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/pim-sieve-editor-26.04.2.tar.xz",
+    "hash": "sha256-THXRPLCvGoOMA4XqGosFo82f3wDrW9f8KQcgYDwNTsg="
   },
   "pimcommon": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/pimcommon-26.04.1.tar.xz",
-    "hash": "sha256-f9IJd2bY0IetArLiAMiImRUKCSzV7kUNTG3yvlZ4Em0="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/pimcommon-26.04.2.tar.xz",
+    "hash": "sha256-o1WPtM9newf3OsPl8MdMF5yJi0VRFaYub0TLBkz+L2I="
   },
   "plasma-camera": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/plasma-camera-26.04.1.tar.xz",
-    "hash": "sha256-fX7Y74kNfr1U7nB3cs+prt9bZiMLVc76EX8dXjPsX0Q="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/plasma-camera-26.04.2.tar.xz",
+    "hash": "sha256-tswN0npCMr3gPwDR/EtNrpGUTk1j5FotfETWpiDjEyY="
   },
   "plasma-phonebook": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/plasma-phonebook-26.04.1.tar.xz",
-    "hash": "sha256-X9fcjxRHwV+0wXqgybeIRMUfwrA8ZPMaXSbEYo7gsqI="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/plasma-phonebook-26.04.2.tar.xz",
+    "hash": "sha256-g+jlwGK+BnhH9nipBuOXiL4fj0SM52Nflpbj0HNRAAM="
   },
   "plasma-settings": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/plasma-settings-26.04.1.tar.xz",
-    "hash": "sha256-eV0jNCkKt25jk9qh3Huhn2knyem4V4kEqd6euRuWNrU="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/plasma-settings-26.04.2.tar.xz",
+    "hash": "sha256-E9baJLsPYYsWWdOp2cRCHbq0fBsCbSC5URD05I6ZRtw="
   },
   "plasmatube": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/plasmatube-26.04.1.tar.xz",
-    "hash": "sha256-jon+tQUmedQewoqyM0r1zL1n6/xKknEJ+i/0em0LvoM="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/plasmatube-26.04.2.tar.xz",
+    "hash": "sha256-RLJhwrhYuYHA9jyrCqjaPPTy87yexdi8UTIk5tIzLeA="
   },
   "poxml": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/poxml-26.04.1.tar.xz",
-    "hash": "sha256-egsPq6An23cyuzZS1DfayyXfV0ZMOEpk1HnvmE4plik="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/poxml-26.04.2.tar.xz",
+    "hash": "sha256-DNFW4M8yB2lBMEvoXilIli6C20ELlDc6DOWzfAllpXE="
   },
   "qmlkonsole": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/qmlkonsole-26.04.1.tar.xz",
-    "hash": "sha256-mb9FA6Qf/uLbzG47a93rJXzJHUSiPwmqM8wu1MC3hl4="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/qmlkonsole-26.04.2.tar.xz",
+    "hash": "sha256-Hyv+oz/4Lr5jNlT8bdqKS1K16Q4RRDlOKDX8uucOqGM="
   },
   "qrca": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/qrca-26.04.1.tar.xz",
-    "hash": "sha256-7FvgbsWTVLjwYfpaRqq/qQqo8LLIIfFWF6K87DKCvo8="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/qrca-26.04.2.tar.xz",
+    "hash": "sha256-xtP8UOILAEyKqYHkkh8RckRoG7q/zi5ofythLksvZCc="
   },
   "rocs": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/rocs-26.04.1.tar.xz",
-    "hash": "sha256-LiK7ithK/eZQEyZm7Daymu2rVgb6aUYYmEipLfyGt3M="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/rocs-26.04.2.tar.xz",
+    "hash": "sha256-3uX5+w59eC5dM2F02txDCI9iNYOexbqp41LC6C6r0T0="
   },
   "signon-kwallet-extension": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/signon-kwallet-extension-26.04.1.tar.xz",
-    "hash": "sha256-4xjepo6g2omlM9zjKvoHN0xowWH11gFIBSLMDQ7o/Os="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/signon-kwallet-extension-26.04.2.tar.xz",
+    "hash": "sha256-qHlfqCemmWuRwQDRDooMMCrn+McxxcxUDVD1pyOiiR8="
   },
   "skanlite": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/skanlite-26.04.1.tar.xz",
-    "hash": "sha256-oLQXhJB7E4+Q+ZnedXo442sAgFvTzFncsuOuYLLQLWE="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/skanlite-26.04.2.tar.xz",
+    "hash": "sha256-2zWLmbCXpb1L7sn6FgCA45D6Heh0iAHmYwKe00Sxqkc="
   },
   "skanpage": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/skanpage-26.04.1.tar.xz",
-    "hash": "sha256-9GjFgS9eafi1gPY+qoiO8z0xOdipmQt0LMs0xoAQ728="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/skanpage-26.04.2.tar.xz",
+    "hash": "sha256-/TPs3Xb9qB0pOYq9SJKELI2Nmm42d/1Q3JWHb0JRnWk="
   },
   "skladnik": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/skladnik-26.04.1.tar.xz",
-    "hash": "sha256-ohPVOJJ2i4AMG+dGXHgElr28mYVlKa5vkrxVxa1UEOY="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/skladnik-26.04.2.tar.xz",
+    "hash": "sha256-5fIC6VtA6Y1Bx3pI7f7p8atBqMaRnxK5eyc9LkxHT+s="
   },
   "step": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/step-26.04.1.tar.xz",
-    "hash": "sha256-Eklp6pVd7DZX5X2MlXo7nPYZ00UP5Z3ZWO7rQNFtk4w="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/step-26.04.2.tar.xz",
+    "hash": "sha256-TrITD29TFt8bJdRMWHh6UnskpXsrD13LV35Fb0W4OT8="
   },
   "svgpart": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/svgpart-26.04.1.tar.xz",
-    "hash": "sha256-oqzMQA8CUdC+RisNHZnPK6G/uZ6/AZsD3S1g3p4VJRM="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/svgpart-26.04.2.tar.xz",
+    "hash": "sha256-H1N+dzUiX/NVzR+Q+OT9FJf0GHLIuHkEDXYJld4dR/c="
   },
   "sweeper": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/sweeper-26.04.1.tar.xz",
-    "hash": "sha256-Goiw2l241/W4xwSzr88Esn8Sh7Mvr6WW/K54zGz8lbQ="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/sweeper-26.04.2.tar.xz",
+    "hash": "sha256-+HuftvAJG+s0wim6DgXaGHGVXV8AO7KxCbCRqY3ODJc="
   },
   "telly-skout": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/telly-skout-26.04.1.tar.xz",
-    "hash": "sha256-OL13l1QMoPrUdD7Gj7+bTvxrdAq65pnFqGaZ9gJApxQ="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/telly-skout-26.04.2.tar.xz",
+    "hash": "sha256-UejUa+eLabpvGmU+Q24s2mhkPPgFGrT97TlTvffH2Bw="
   },
   "tokodon": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/tokodon-26.04.1.tar.xz",
-    "hash": "sha256-BsG5sMN9WOOIvZDFlPQrVq7n5gx2eMZ+917kervFMfE="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/tokodon-26.04.2.tar.xz",
+    "hash": "sha256-fsSiv25IJegUvTIw+uYghSzoHRY3BNy94r89GXmZPQs="
   },
   "umbrello": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/umbrello-26.04.1.tar.xz",
-    "hash": "sha256-1czOkkCRVY12tr8CRd6zQst6/Mjb+uUgW7NmgRTtIGA="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/umbrello-26.04.2.tar.xz",
+    "hash": "sha256-/LPGSn8leA2YWqt21uzA5fpePB4UStHVq15Q7KcUtnA="
   },
   "yakuake": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/yakuake-26.04.1.tar.xz",
-    "hash": "sha256-GqdddRaa50yAbJ2wVsw98ysVhqtsbXg0ToJBE4bvpFc="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/yakuake-26.04.2.tar.xz",
+    "hash": "sha256-3YUyBusyW5aGbPFNKAQIigmI2A/iI29SQPt6j09xZ28="
   },
   "zanshin": {
-    "version": "26.04.1",
-    "url": "mirror://kde/stable/release-service/26.04.1/src/zanshin-26.04.1.tar.xz",
-    "hash": "sha256-t1xZ601zarnjbPmdccpTmUXNaez/yoH1rnbsfNiIqEU="
+    "version": "26.04.2",
+    "url": "mirror://kde/stable/release-service/26.04.2/src/zanshin-26.04.2.tar.xz",
+    "hash": "sha256-Q0VFGAIetXr28otft2Xy9+upNRbenDuW76cYFPynpk8="
   }
 }
\ No newline at end of file
